import sys

if __name__ == "__main__":
  arguments = sys.argv
  if (len(arguments) != 3):
    print("Incorrect number of arguments")
    exit(1)
  path_to_hex_file = arguments[1]
  path_to_reg_assign_file = arguments[2]
  
  try:
    hex_file = open(path_to_hex_file)
  except:
    print("Some thing went wrong when opening the file")
    exit(1)
    
  try:
    reg_assign_file = open(path_to_reg_assign_file, "w+")
  except:
    print("Some thing went wrong when opening the file")
    exit(1)
    
  word_number = 0;  
  while (line := hex_file.readline()) != "":
    instruction = line.strip()
    if len(instruction) != 8:
      print("Invalid format")
      print(instruction)
      exit(1)
    instruction_bytes = [instruction[2 * i] + instruction[2 * i + 1] for i in range(4)]
    for byte_number in range(4):
      reg_assign_line = f"mem_cell[{word_number * 4 + byte_number}] = 8'h{instruction_bytes[byte_number]};\n"
      reg_assign_file.write(reg_assign_line)
    word_number += 1
    
  hex_file.close()
  reg_assign_file.close()