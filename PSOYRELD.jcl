//jobname  JOB (acct-info),'RELOAD TABLE',CLASS=A,MSGCLASS=X,
//         MSGLEVEL=(1,1),NOTIFY=&SYSUID
//*
//********************************************************************
//* RELOAD TABLE WITH IDENTITY COLUMN USING MODIFIED CONTROL CARD
//********************************************************************
//RELOAD   EXEC DSNUPROC,SYSTEM=DB2_subsystem_name,UID='user.ID',
//         UTPROC=''
//*
//SYSREC   DD DSN=your.unload.data.file,      <-- Data from UNLOAD step
//         DISP=SHR
//*
//SYSIN    DD DSN=your.load.control.cards,   <-- Your MODIFIED control card
//         DISP=SHR
/*