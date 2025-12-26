FASTA="./EffectStr/EffectStr_Ind/250414_pLDDT_70_seq.fasta"

./interproscan-5.65-97.0/interproscan.sh -appl Pfam -i $FASTA -f tsv
# ./interproscan-5.65-97.0/interproscan.sh -appl Pfam,Gene3D,SUPERFAMILY -i $FASTA -f tsv

