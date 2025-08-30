//jobname  JOB (acct-info),'UNLOAD-MODIFY-LOAD',CLASS=A,MSGCLASS=X,
//         MSGLEVEL=(1,1),NOTIFY=&SYSUID
//*
//********************************************************************
//* STEP 1: UNLOAD THE TABLE DATA AND GENERATE THE LOAD CARD
//********************************************************************
//UNLOAD   EXEC DSNUPROC,SYSTEM=DB2_subsystem_name,UID='user.ID',
//         UTPROC=''
//SYSREC   DD DSN=your.unload.data.file,
//         DISP=(NEW,CATLG,DELETE),
//         SPACE=(CYL,(10,5),RLSE),UNIT=SYSDA
//SYSPUNCH DD DSN=&&PUNCH,      <-- Use a temporary dataset
//         DISP=(NEW,PASS),
//         SPACE=(TRK,(1,1)),
//         DCB=(RECFM=FB,LRECL=80,BLKSIZE=800)
//SYSIN    DD *
  UNLOAD DATA FROM TABLE your_schema.your_table
    PUNCHDDN SYSPUNCH
    UNLDDN   SYSREC
/*
//********************************************************************
//* STEP 2: MODIFY THE LOAD CARD - REPLACE 'RESUME YES' WITH 'REPLACE'
//********************************************************************
//MODIFY   EXEC PGM=IEBGENER
//SYSPRINT DD SYSOUT=*
//SYSUT1   DD DSN=&&PUNCH,      <-- Input: original control card
//         DISP=(OLD,DELETE)
//SYSUT2   DD DSN=&&LOADCARD,   <-- Output: modified control card
//         DISP=(NEW,PASS),
//         SPACE=(TRK,(1,1)),
//         DCB=(RECFM=FB,LRECL=80,BLKSIZE=800)
//SYSIN    DD *
  GENERATE MAXFLDS=1
  RECORD FIELD=(80,1,,1)
  /* FIND THE LINE CONTAINING 'RESUME YES' AND REPLACE THE FIELD */
  /* This assumes RESUME YES starts around column 30. Adjust if needed. */
  RECORD IDENT=(30,11,'RESUME YES'),
         FIELD=(80,1,,1),
         CHANGE=(FIELD=(11,`REPLACE   `,,30))
/*
//********************************************************************
//* STEP 3: RELOAD THE TABLE USING THE MODIFIED CONTROL CARD
//********************************************************************
//RELOAD   EXEC DSNUPROC,SYSTEM=DB2_subsystem_name,UID='user.ID',
//         UTPROC=''
//SYSREC   DD DSN=your.unload.data.file,
//         DISP=SHR
//SYSIN    DD DSN=&&LOADCARD,   <-- Input: The MODIFIED control card
//         DISP=(OLD,DELETE)
/*