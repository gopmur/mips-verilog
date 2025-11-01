import sys

if __name__ == "__main__":
  arguments = sys.argv
  if len(arguments) != 3:
    print("Incorrect number of arguments")
    exit(1)
  path_to_target = arguments[2]
  path_to_code = arguments[1]
  try:
    code_file = open(path_to_code)
  except:
    print("Some thing went wrong when opening the file")
    exit(1)
  
  formatted_instructions: list[str] = []
  
  while (line := code_file.readline()) != "":
    instruction = line.strip()
    if len(instruction) != 8:
      print("Invalid format")
      print(instruction)
      exit(1)
    formatted_instructions.append(" ".join([instruction[2*i] + instruction[2*i + 1] for i in range(4)]))
  
  code_file.close()
  code_file = open(path_to_target, "w+")  
  
  for formatted_instruction in formatted_instructions:
    code_file.write(formatted_instruction + "\n")
  
  code_file.close()