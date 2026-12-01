// Apply register/stack signatures to Borland C++ 3.x RTL compiler helpers in resident seg 0000 (flat 1000).
// @category SKS
import ghidra.app.script.GhidraScript;
import ghidra.program.model.address.*;
import ghidra.program.model.listing.*;
import ghidra.program.model.data.*;
import ghidra.program.model.lang.*;
import ghidra.program.model.symbol.*;

public class SksHelpers extends GhidraScript {
    Register R(String n){ return currentProgram.getRegister(n); }
    DataType L(){ return new SignedDWordDataType(); }
    DataType UL(){ return new DWordDataType(); }
    DataType FP(){ return new PointerDataType(new ByteDataType(),4); }
    Function fn(int off) throws Exception {
        Address a=currentProgram.getAddressFactory().getAddress("1000:"+String.format("%04x",off));
        Function f=getFunctionAt(a);
        if(f==null){ disassemble(a); f=createFunction(a,null); }
        return f;
    }
    void regsig(int off,String name,DataType rt,Register[] rr,Object[][] ps) throws Exception {
        Function f=fn(off);
        f.setName(name,SourceType.USER_DEFINED);
        Parameter[] P=new Parameter[ps.length];
        for(int i=0;i<ps.length;i++){
            Object[] p=ps[i]; VariableStorage st;
            if(p[2] instanceof Integer) st=new VariableStorage(currentProgram,(Integer)p[2],((DataType)p[1]).getLength());
            else st=new VariableStorage(currentProgram,(Register[])p[2]);
            P[i]=new ParameterImpl((String)p[0],(DataType)p[1],st,currentProgram);
        }
        ReturnParameterImpl ret = rt==null? new ReturnParameterImpl(VoidDataType.dataType,VariableStorage.VOID_STORAGE,currentProgram)
            : new ReturnParameterImpl(rt,new VariableStorage(currentProgram,rr),currentProgram);
        f.updateFunction(null,ret,Function.FunctionUpdateType.CUSTOM_STORAGE,true,SourceType.USER_DEFINED,P);
        println("helper "+name+" @"+f.getEntryPoint()+" : "+f.getPrototypeString(true,true));
    }
    public void run() throws Exception {
        Register[] DXAX={R("DX"),R("AX")}, CXBX={R("CX"),R("BX")};
        regsig(0x0938,"LXMUL",L(),DXAX,new Object[][]{{"a",L(),DXAX},{"b",L(),CXBX}});
        regsig(0x0a72,"LXLSH",L(),DXAX,new Object[][]{{"a",L(),DXAX},{"n",new ByteDataType(),new Register[]{R("CL")}}});
        regsig(0x0a93,"LXRSH",L(),DXAX,new Object[][]{{"a",L(),DXAX},{"n",new ByteDataType(),new Register[]{R("CL")}}});
        regsig(0x0ab3,"LXURSH",UL(),DXAX,new Object[][]{{"a",UL(),DXAX},{"n",new ByteDataType(),new Register[]{R("CL")}}});
        regsig(0x0ad4,"PADD",FP(),DXAX,new Object[][]{{"p",FP(),DXAX},{"n",L(),CXBX}});
        String[] dv={"LDIV","LUDIV","LMOD","LUMOD"}; int[] da={0x09c4,0x09cb,0x09d3,0x09db};
        for(int i=0;i<4;i++){
            DataType t=(i%2==1)?UL():L();
            regsig(da[i],dv[i],t,DXAX,new Object[][]{{"a",t,4},{"b",t,8}});
            fn(da[i]).setStackPurgeSize(8);
        }
        regsig(0x094f,"SCOPY",null,null,new Object[][]{{"src",FP(),4},{"dst",FP(),8},{"n",new WordDataType(),new Register[]{R("CX")}}});
        fn(0x094f).setStackPurgeSize(8);
    }
}
