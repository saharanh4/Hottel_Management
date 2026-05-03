from tabulate import tabulate


class Customer:
    def __init__(self, name):
        self.name = name
        self.items = []

    def add_item(self, item_id, item_name, quantity, price):
        total_price = quantity * price

        item = {
            'item_id': item_id,
            'item_name': item_name,
            'quantity': quantity,
            'price': price,
            'total_price': total_price
        }

        self.items.append(item)

    def get_items(self):
        return self.items

    def display_items(self):
        table_data = []

        for item in self.items:
            table_data.append([
                item['item_id'],
                item['item_name'],
                item['quantity'],
                item['price'],
                item['total_price']
            ])

        return table_data

    def get_item_by_name(self, item_name):
        item_name = item_name.lower().strip()

        for item in self.items:
            if item_name in item['item_name'].lower():
                return item

        return None


def handle_query(customers, query):
    query_parts = query.lower().split(" ")

    if "items" in query_parts and "of" in query_parts:
        customer_name = query_parts[-1]

        for customer in customers:
            if customer.name.lower() == customer_name:
                return customer.get_items()

    elif "price" in query_parts and "of" in query_parts:
        item_name = " ".join(
            query_parts[query_parts.index("of") + 1:]
        ).strip()

        for customer in customers:
            item = customer.get_item_by_name(item_name)

            if item:
                return f"Price of {item_name}: {item['price']}"

        return f"No item found with the name {item_name}"

    elif "quantity" in query_parts and "of" in query_parts:
        item_name = " ".join(
            query_parts[query_parts.index("of") + 1:]
        ).strip()

        for customer in customers:
            item = customer.get_item_by_name(item_name)

            if item:
                return f"Quantity of {item_name}: {item['quantity']}"

        return f"No item found with the name {item_name}"

    elif "total" in query_parts and "price" in query_parts and "of" in query_parts:
        item_name = " ".join(
            query_parts[query_parts.index("of") + 1:]
        ).strip()

        for customer in customers:
            item = customer.get_item_by_name(item_name)

            if item:
                return f"Total price of {item_name}: {item['total_price']}"

        return f"No item found with the name {item_name}"

    else:
        return "Invalid query format"


def input_customer_data():
    customer_name = input("Enter customer name: ")
    customer = Customer(customer_name)

    while True:
        item_id = int(input("Enter item ID: "))
        item_name = input("Enter item name: ")
        quantity = int(input("Enter item quantity: "))
        price = float(input("Enter item price: "))

        customer.add_item(item_id, item_name, quantity, price)

        more_items = input(
            "Do you want to add more items for this customer? (yes/no): "
        ).lower()

        if more_items != 'yes':
            break

    return customer


customers = []

num_customers = int(input("How many customers do you want to input? "))

for _ in range(num_customers):
    customer = input_customer_data()
    customers.append(customer)


print("\nCustomer and Item Details:\n")

for customer in customers:
    print(f"Customer: {customer.name}")

    table_data = customer.display_items()

    headers = ['Item ID', 'Item Name', 'Quantity', 'Price', 'Total Price']

    print(tabulate(table_data, headers=headers, tablefmt="grid"))
    print("\n")


while True:
    query = input(
        "Enter your query (e.g., items of Arun, price of Laptop, quantity of Laptop) or 'exit' to quit: "
    )

    if query.lower() == 'exit':
        print("Exiting the program.")
        break

    result = handle_query(customers, query)

    if isinstance(result, list):
        print("Items of the customer:")

        table_data = []

        for item in result:
            table_data.append([
                item['item_id'],
                item['item_name'],
                item['quantity'],
                item['price'],
                item['total_price']
            ])

        print(tabulate(
            table_data,
            headers=['Item ID', 'Item Name', 'Quantity', 'Price', 'Total Price'],
            tablefmt="grid"
        ))

    else:
        print(result)