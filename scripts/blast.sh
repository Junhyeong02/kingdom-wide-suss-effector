# conda activate blastp
db_fasta="./cyto_effector/total_cyto_with_structure.fasta"
query_fasta="./cyto_effector/func_effect.fasta"
result="./func_effect_blast"

makeblastdb -in ${db_fasta} -dbtype prot -parse_seqids
blastp -db ${db_fasta} -query ${query_fasta} -out ${result} -evalue 0.001 -outfmt 6
