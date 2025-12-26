import pandas as pd
from Bio import SeqIO

# Excel 파일에서 데이터 읽기
N="One"
tsv_path = "./${N}_effectorp.tsv"  # 여기에 실제 파일 경로를 입력하세요
df = pd.read_excel(tsv_path, header = 1, usecols = ['# Identifier', 'Prediction'])

# Gene을 분류하여 해당하는 유전자 ID 추출
cytoplasmic_effector = df[df['Prediction'] == 'Cytoplasmic effector']['# Identifier']
cytoplasmic_apoplastic_effector = df[df['Prediction'] == 'Cytoplasmic/apoplastic effector']['# Identifier']

# 전체 fasta 파일에서 해당하는 유전자만 추출
fasta_path = "${N}_effectorp.fasta"  # 여기에 실제 파일 경로를 입력하세요
output = "${N}_cyto_effect.fasta"  # 여기에 원하는 출력 파일 경로를 입력하세요

selected_genes = set(cytoplasmic_effector) | set(cytoplasmic_apoplastic_effector)

with open(output_file_path, 'w') as output_file:
    for record in SeqIO.parse(fasta_path, 'fasta'):
        gene_id = record.id.split('|')[2]
        if gene_id in selected_genes:
            SeqIO.write(record, output, 'fasta')

print(f"Selected genes saved to {output}")
