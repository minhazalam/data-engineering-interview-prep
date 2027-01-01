def error_logs(file_path):
    with open(file_path, "r", encoding="utf-8") as file:
        for line in file:
            if "ERROR" in line:
                yield line


errors = error_logs("data-engineering-interview-prep/python/generators/application.log")
# count = 0
# for error in errors:
#     print(error)
#     count += 1
# print(f"Total error lines: {count}")


# errors = error_logs("application.log")

error_list = list(errors)

print(len(error_list))
print(list(errors))
print(error_list)
