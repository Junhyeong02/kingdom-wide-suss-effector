C=0.5
E=0.0001

PDB="./Pan-Effectorome/*.pdb"
INPUTDB="./db/structure_Pan_entry_tm.db"
OUTPUTDB="./cluster/foldseek_Pan_c${C}_e${E}_tm.db"
TSV="./foldseek_Pan_c${C}_e${E}_tm.tsv"

foldseek createdb $PDB $INPUTDB --threads 16
foldseek cluster $INPUTDB $OUTPUTDB temp -c ${C} -e ${E} -s 7.5 --threads 16                                                                                                                                 
foldseek createtsv $INPUTDB $INPUTDB $OUTPUTDB $TSV