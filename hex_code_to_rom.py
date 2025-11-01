import sys

if __name__ == "__main__":
  arguments = sys.argv
  if (len(arguments) != 3):
    print("Incorrect number of arguments")
    exit(1)
  path_to_hex_file = arguments[1]
  path_to_rom_file = arguments[2]
  
  try:
    hex_file = open(path_to_hex_file)
  except:
    print("Some thing went wrong when opening the file")
    exit(1)
    
  try:
    rom_file = open(path_to_rom_file, "w+")
  except:
    print("Some thing went wrong when opening the file")
    exit(1)
    
  word_number = 0;  
  rom_file.write("assign data_out = \n")
  while (line := hex_file.readline()) != "":
    instruction = line.strip()
    if len(instruction) != 8:
      print("Invalid format")
      print(instruction)
      exit(1)
    rom_line = f"\taddress == 32'd{word_number} ? 32'h{instruction} :\n"
    rom_file.write(rom_line)
    word_number += 1
  rom_file.write("\t32'h00000000;\n")
    
  hex_file.close()
  rom_file.close()