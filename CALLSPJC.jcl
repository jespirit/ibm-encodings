//CALLSPJC JOB (accounting),'Your Name',CLASS=A,MSGCLASS=X,NOTIFY=&SYSUID
//*********************************************************************
//* JCL TO PRE-COMPILE, COMPILE, AND LINK-EDIT A DB2 COBOL PROGRAM    *
//*********************************************************************
//DEFAULTS JCLLIB ORDER=(IGY.V6R3.SIGYJCL)  <-- May vary at your site
//*-------------------------------------------------------------------*
//* STEP 1: DB2 PRE-COMPILER                                          *
//*-------------------------------------------------------------------*
//PCOMPILE EXEC PGM=DSNHPC,
//             PARM='HOST(COB2),SOURCE'
//STEPLIB  DD DSN=DB2.V13.SDSNLOAD,DISP=SHR   <-- Your DB2 Load Library
//DBRMLIB  DD DSN=MY.PROJECT.DBRM(CALLSP),DISP=SHR
//SYSLIB   DD DSN=MY.PROJECT.COBCPY,DISP=SHR  <-- Your COBOL Copybook Lib
//SYSIN    DD DSN=MY.PROJECT.SRCLIB(CALLSP),DISP=SHR
//SYSOUT   DD SYSOUT=*
//SYSPRINT DD SYSOUT=*
//SYSCIN   DD DSN=&SYSCIN,DISP=(NEW,PASS),
//            SPACE=(TRK,(1,1)),UNIT=SYSDA,
//            DCB=(RECFM=FB,LRECL=80,BLKSIZE=27920)
//*-------------------------------------------------------------------*
//* STEP 2: COMPILE THE MODIFIED COBOL SOURCE                         *
//*-------------------------------------------------------------------*
//COMPILE  EXEC PGM=IGYCRCTL,
//             PARM='SQL(DB2),NODYNAM'
//STEPLIB  DD DSN=IGY.V6R3.SIGYCOMP,DISP=SHR  <-- Your COBOL Compiler Lib
//SYSLIN   DD DSN=&LOADSET,DISP=(NEW,PASS),
//            SPACE=(TRK,(3,3)),UNIT=SYSDA,
//            DCB=(RECFM=FB,LRECL=80,BLKSIZE=27920)
//SYSIN    DD DSN=&SYSCIN,DISP=(OLD,DELETE)   <-- Input from PCOMPILE
//SYSLIB   DD DSN=MY.PROJECT.COBCPY,DISP=SHR
//SYSPRINT DD SYSOUT=*
//SYSUT1   DD UNIT=SYSDA,SPACE=(CYL,(1,1))
//SYSUT2   DD UNIT=SYSDA,SPACE=(CYL,(1,1))
//SYSUT3   DD UNIT=SYSDA,SPACE=(CYL,(1,1))
//SYSUT4   DD UNIT=SYSDA,SPACE=(CYL,(1,1))
//SYSUT5   DD UNIT=SYSDA,SPACE=(CYL,(1,1))
//*-------------------------------------------------------------------*
//* STEP 3: LINK-EDIT INTO AN EXECUTABLE LOAD MODULE                  *
//*-------------------------------------------------------------------*
//LKED     EXEC PGM=IEWL,
//             PARM='LIST,XREF,LET,RENT,DYNAM=DLL,AMODE=31,RMODE=ANY'
//SYSLMOD  DD DSN=MY.APPL.LOADLIB(CALLSP),DISP=SHR
//SYSLIN   DD DSN=&LOADSET,DISP=(OLD,DELETE)
//         DD *
  INCLUDE DSNELI
/*
//SYSLIB   DD DSN=CEE.SCEELKED,DISP=SHR
//SYSPRINT DD SYSOUT=*
//SYSUT1   DD UNIT=SYSDA,SPACE=(TRK,(10,10))
//