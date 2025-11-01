import sys
import math

if __name__ == "__main__":
  arguments = sys.argv
  if (len(arguments) != 3):
    print("Incorrect number of arguments")
    exit(1)
  path_to_hex_file = arguments[1]
  path_to_mif_file = arguments[2]
  
  try:
    hex_file = open(path_to_hex_file)
  except:
    print("Some thing went wrong when opening the file")
    exit(1)
    
  try:
    mif_file_1 = open(f"{path_to_mif_file[:len(path_to_mif_file)-4]}_1.mif", "w+")
    mif_file_2 = open(f"{path_to_mif_file[:len(path_to_mif_file)-4]}_2.mif", "w+")
    mif_file_3 = open(f"{path_to_mif_file[:len(path_to_mif_file)-4]}_3.mif", "w+")
    mif_file_4 = open(f"{path_to_mif_file[:len(path_to_mif_file)-4]}_4.mif", "w+")
  except:
    print("Some thing went wrong when opening the file")
    exit(1)
    
  depth = 64
  width = 8
  address_bit_count = math.log2(depth)
  address_hex_length: int = math.ceil(address_bit_count / 4) 
  
  mif_file_1.write(f"DEPTH = {depth};\n")
  mif_file_1.write(f"WIDTH = {width};\n")
  mif_file_1.write("ADDRESS_RADIX = HEX;\n")
  mif_file_1.write("DATA_RADIX = HEX;\n")
  mif_file_1.write("CONTENT\n")
  mif_file_1.write("BEGIN\n")
  
  mif_file_2.write(f"DEPTH = {depth};\n")
  mif_file_2.write(f"WIDTH = {width};\n")
  mif_file_2.write("ADDRESS_RADIX = HEX;\n")
  mif_file_2.write("DATA_RADIX = HEX;\n")
  mif_file_2.write("CONTENT\n")
  mif_file_2.write("BEGIN\n")
  
  mif_file_3.write(f"DEPTH = {depth};\n")
  mif_file_3.write(f"WIDTH = {width};\n")
  mif_file_3.write("ADDRESS_RADIX = HEX;\n")
  mif_file_3.write("DATA_RADIX = HEX;\n")
  mif_file_3.write("CONTENT\n")
  mif_file_3.write("BEGIN\n")
  
  mif_file_4.write(f"DEPTH = {depth};\n")
  mif_file_4.write(f"WIDTH = {width};\n")
  mif_file_4.write("ADDRESS_RADIX = HEX;\n")
  mif_file_4.write("DATA_RADIX = HEX;\n")
  mif_file_4.write("CONTENT\n")
  mif_file_4.write("BEGIN\n")

  word_number = 0;  
  while ((line := hex_file.readline()) and word_number < depth) != "":
    instruction = line.strip()
    if len(instruction) != 8:
      print("Invalid format")
      print(instruction)
      exit(1)
    instruction_bytes = [instruction[2*i] + instruction[2*i + 1] for i in range(4)]
    mif_line = f"\t{hex(word_number)[2:].zfill(address_hex_length)} : {instruction_bytes[0]};\n"
    mif_file_1.write(mif_line)
    word_number += 1  
  mif_file_1.write("END;\n")
  mif_file_1.close()
  
  
  hex_file = open(path_to_hex_file)
  word_number = 0;  
  while ((line := hex_file.readline()) and word_number < depth) != "":
    instruction = line.strip()
    if len(instruction) != 8:
      print("Invalid format")
      print(instruction)
      exit(1)
    instruction_bytes = [instruction[2*i] + instruction[2*i + 1] for i in range(4)]
    mif_line = f"\t{hex(word_number)[2:].zfill(address_hex_length)} : {instruction_bytes[1]};\n"
    mif_file_2.write(mif_line)
    word_number += 1  
  mif_file_2.write("END;\n")
  mif_file_2.close()
  hex_file.close()
  
  hex_file = open(path_to_hex_file)
  word_number = 0;  
  while ((line := hex_file.readline()) and word_number < depth) != "":
    instruction = line.strip()
    if len(instruction) != 8:
      print("Invalid format")
      print(instruction)
      exit(1)
    instruction_bytes = [instruction[2*i] + instruction[2*i + 1] for i in range(4)]
    mif_line = f"\t{hex(word_number)[2:].zfill(address_hex_length)} : {instruction_bytes[2]};\n"
    mif_file_3.write(mif_line)
    word_number += 1  
  mif_file_3.write("END;\n")
  mif_file_3.close()
  hex_file.close()
  
  hex_file = open(path_to_hex_file)
  word_number = 0;  
  while ((line := hex_file.readline()) and word_number < depth) != "":
    instruction = line.strip()
    if len(instruction) != 8:
      print("Invalid format")
      print(instruction)
      exit(1)
    instruction_bytes = [instruction[2*i] + instruction[2*i + 1] for i in range(4)]
    mif_line = f"\t{hex(word_number)[2:].zfill(address_hex_length)} : {instruction_bytes[3]};\n"
    mif_file_4.write(mif_line)
    word_number += 1  
  mif_file_4.write("END;\n")
  mif_file_4.close()
  hex_file.close()