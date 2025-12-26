# colabfold_batch --amber --use-gpu-relax --templates --num-relax=1 ./Cytoplasmic_Effector/Alsol_cyto_effect.fasta ./results/Alsol/
# colabfold_batch --amber --use-gpu-relax --templates --num-relax=1 ./Cytoplasmic_Effector/aphanidermatum_cyto_effect.fasta ./results/aphanidermatum/
# colabfold_batch --amber --use-gpu-relax --templates --num-relax=1 ./Cytoplasmic_Effector/capsici_cyto_effect.fasta ./results/capsici/
# colabfold_batch --amber --use-gpu-relax --templates --num-relax=1 ./Cytoplasmic_Effector/Fol_cyto_effect.fasta ./results/Fol/
# colabfold_batch --amber --use-gpu-relax --templates --num-relax=1 ./Cytoplasmic_Effector/One_cyto_effect.fasta ./results/One/
# colabfold_batch --amber --use-gpu-relax --templates --num-relax=1 ./Cytoplasmic_Effector/parasitica_cyto_effect.fasta ./results/parasitica/
# colabfold_batch --amber --use-gpu-relax --templates --num-relax=1 ./Cytoplasmic_Effector/Colgl_cyto_effect.fasta ./results/Colgl/
# colabfold_batch --amber --use-gpu-relax --templates --num-relax=1 ./Cytoplasmic_Effector/Pst_T3E.fasta ./results/Pst/
# colabfold_batch --amber --use-gpu-relax --templates --num-relax=1 ./Cytoplasmic_Effector/Botci1_new.fasta ./results/Botci/
# colabfold_batch --amber --use-gpu-relax --templates --num-relax=1 ./Cytoplasmic_Effector/Clafu1_cyto_effect.fasta ./results/Clafu1_new
# colabfold_batch --amber --use-gpu-relax --templates --num-relax=1 ./Cytoplasmic_Effector/Phyinf1_cyto_effect.fasta ./results/Phyinf_new
colabfold_batch --amber --use-gpu-relax --templates --num-relax=1 ./Cytoplasmic_Effector/FUSoxy_cyto_effect.fasta ./results/FUSoxy_new

#RFdiffusion Initial Guess.
#colabfold_batch --amber --use-gpu-relax --num-relax=1 --msa-mode single_sequence ./RFdiffusion/Initial_guess/t.fasta ./RFdiffusion/Initial_guess/t 

#RFdiffusion Binder Confidence check.
#colabfold_batch --amber --use-gpu-relax --num-relax=1 --custom-template-path ./RFdiffusion/Initial_guess/pdb ./RFdiffusion/Initial_guess/t.fasta ./RFdiffusion/Binder_conf/

#colabfold_batch --amber --use-gpu-relax --templates --num-relax=1 ./CDS/CDS_homologs.fasta ./CDS/CDS_homologs

#colabfold_batch --amber --use-gpu-relax --templates --num-relax=1 ./MOE/MOE.fasta ./MOE/MOE_result

#colabfold_batch --amber --use-gpu-relax --templates --num-relax=1 ./BLP_input/XopAU_BLPs.fasta ./BLP_output/XopAU
# colabfold_batch --amber --use-gpu-relax --templates --num-relax=1 ./BLP_input/Pc511282_combined.fasta ./BLP_new/Pc
# colabfold_batch --amber --use-gpu-relax --templates --num-relax=1 ./BLP_input/Pp01790_combined.fasta ./BLP_new/Pp
# colabfold_batch --amber --use-gpu-relax --templates --num-relax=1 ./BLP_input/Cg6034_combined.fasta ./BLP_new/Cg


