import os
import shutil

def copy_pdb_files_to_folder(id_file, pdb_directory, output_folder):
    """
    특정 Protein ID에 해당하는 PDB 파일을 찾아서 지정된 폴더로 복사하는 함수
    :param id_file: Protein ID들이 기록된 텍스트 파일 경로
    :param pdb_directory: PDB 파일이 저장된 로컬 디렉토리
    :param output_folder: PDB 파일을 복사할 폴더 경로
    """
    # Protein ID들을 읽어옴
    with open(id_file, "r") as id_handle:
        protein_ids = [line.strip() for line in id_handle]

    # 출력 폴더 생성 (없는 경우)
    os.makedirs(output_folder, exist_ok=True)

    # 각 Protein ID에 대해 PDB 파일을 찾아서 출력 폴더로 복사
    for protein_id in protein_ids:
        pdb_file_for_id = get_pdb_file_by_name(protein_id, pdb_directory)
        if pdb_file_for_id:
            copy_file_to_folder(pdb_file_for_id, output_folder)

def get_pdb_file_by_name(name, pdb_directory="."):
    """
    특정 이름에 해당하는 PDB 파일을 로컬 디렉토리에서 찾아서 반환하는 함수
    :param name: 찾을 PDB 파일의 이름 또는 일부 이름
    :param pdb_directory: PDB 파일이 저장된 로컬 디렉토리
    :return: 찾은 PDB 파일의 경로 (없으면 None)
    """
    # 디렉토리에서 PDB 파일을 검색
    for filename in os.listdir(pdb_directory):
        if name in filename and filename.endswith(".pdb"):
            return os.path.join(pdb_directory, filename)

    return None

def copy_file_to_folder(file_path, output_folder):
    """
    파일을 지정된 폴더로 복사하는 함수
    :param file_path: 복사할 파일의 경로
    :param output_folder: 복사할 폴더의 경로
    """
    try:
        shutil.copy(file_path, os.path.join(output_folder, os.path.basename(file_path)))
    except Exception as e:
        print(f"복사 중 오류 발생: {e}")

# Protein ID 파일, PDB 파일이 저장된 디렉토리, 결과를 저장할 폴더 경로 입력
id_file_path = "./cyto.txt"
pdb_directory_to_search = "./EffectStr_Ind/Xee_pdb"
output_folder = "./Pan-Cyto"

# Protein ID에 해당하는 PDB 파일을 지정된 폴더로 복사
copy_pdb_files_to_folder(id_file_path, pdb_directory_to_search, output_folder)
