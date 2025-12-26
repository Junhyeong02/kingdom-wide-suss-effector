import argparse
import os

from glob import glob

from multiprocessing import Pool, Manager

from Bio.PDB import MMCIFParser
from Bio.PDB.PDBIO import PDBIO

def mmcif2pdb(mmcif):
    out = mmcif.replace(".mmcif", ".pdb")

    parser = MMCIFParser()
    structure = parser.get_structure("Model 1", mmcif)

    io = PDBIO(use_model_flag = 1)
    io.set_structure(structure)
    io.save(out)

    return                                                                                                                                                                                                                                                                                                                                                              
if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--mmcif", required = True, type=str)
    parser.add_argument("--cpu", default = 8, type=int)

    args = parser.parse_args()

    mmcifs = glob(os.path.join(args.mmcif, "*.mmcif"))

    with Pool(processes=args.cpu) as pool:
        pool.map(mmcif2pdb, mmcifs)



   
