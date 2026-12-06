# Databases资料库，SQL和nonSQL数据库的区别
import sqlite3
conn = sqlite3.connect("test.db")  # 创建储存文件夹
cursor = conn.cursor()  # 创建游标，执行SQL的工具
# cursor.execute(
#    """create table people(id inteager primary key,name text,count integer)""")  # 创建表格
# 创建SQL，叫做table people，里面有三列，id是整型，name是文本型，count是整型
# cursor.execute("""insert into people(name,count) values("Bob",15)""")  # 插入数据

conn = sqlite3.connect("datafile.db")
cursor = conn.cursor()
cursor.execute(
    #    """create table people(id integer primary key,name text,count integer)""")
    # 把原来的改成这样：如果表存在它就会静默跳过，如果不存在才会创建
    """create table IF NOT EXISTS people(id integer primary key, name text, count integer)""")
cursor.execute("""insert into people(name,count) values(?,?)""", ("Bob", 25))
cursor.execute("""insert into people(name,count) values(:username,:usercount)""", {
               "username": "Grace", "usercount": 27})  # 新添加资料
conn.commit()  # 事务提交（把改动写入文件，必须！）
conn.close()  # 关闭链接

# 提取内容
conn = sqlite3.connect("datafile.db")
cursor = conn.cursor()
result = cursor.execute("select * from people")  # 查询所有资料
print(result.fetchmany(2))  # 取出前两条数据
conn.commit()
conn.close()
# [(1, 'Bob', 25), (2, 'Grace', 27)]

# Update 更改删除
conn = sqlite3.connect("datafile.db")
cursor = conn.cursor()
cursor.execute("""update people set count = :usercount where name = :username""", {
               "username": "Bob", "usercount": 39})  # 更改Bob的count为39
result = cursor.execute("select * from people")
print(result.fetchall())  # 取出所有数据
conn.commit()
conn.close()  # 会更改之前储存的数据

# 删除特定的数据
conn = sqlite3.connect("datafile.db")
cursor = conn.cursor()
cursor.execute(
    """Delete from people where name = 'Grace'""")  # SQL语法，字符串必须用单引号，删除grace的资料
result = cursor.execute("select * from people")
print(result.fetchall())  # 取出所有数据
conn.commit()
conn.close()  # 会更改之前储存的数据
