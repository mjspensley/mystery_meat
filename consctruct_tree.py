# import required packages
from Bio import AlignIO
from Bio.Align import MultipleSeqAlignment
from Bio.Phylo.TreeConstruction import DistanceCalculator
from Bio.Phylo.TreeConstruction import DistanceTreeConstructor
from Bio import Phylo

# read alignment file and assign to new variable
alignment = AlignIO.read("msa.fa", "fasta")

# create a new MSA object 
msa = MultipleSeqAlignment(alignment)

# calculate distance matrix
calculator = DistanceCalculator("blosum62")                     
distance_matrix = calculator.get_distance(msa)   

# construct unrooted phylogenetic tree using neighbour joining method
constructor = DistanceTreeConstructor()                         
nj_tree = constructor.nj(distance_matrix)            

# export as nexus tree file
Phylo.write(nj_tree, "nj_tree.nex", "nexus")