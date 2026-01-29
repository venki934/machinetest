# class BankAccount:
#     def __init__(self, owner, balance):
#         self.owner = owner
#         self.balance = balance

#     def deposit(self, amount):
#         if amount <= 0:
#             self.balance += amount
#         return self.balance

#     def withdraw(self, amount):
#         self.balance -= amount
#         return self.balance

#     def get_balance(self):
#         return self.balance
    
# account=BankAccount("kiran",5000)
# print(account)




word1="Good Morning Every One"
split=word1.split()
rev=split.reverse()

print(rev)