items <- data.frame(
    itemCode = c(1001, 1002, 1003, 1004, 1005),
    itemCategory = c("Electronics", "Desktop Supplies",
                     "Office Supplies", "USB", "CD Drive"),
    itemPrice = c(700, 300, 350, 400, 800)
)

print(items)

result <- subset(items, itemPrice >= 350)

print(result)

items <- data.frame(
    itemCode = c(1001, 1002, 1003, 1004, 1005),
    itemCategory = c("Electronics", "Desktop Supplies",
                     "Office Supplies", "USB", "CD Drive"),
    itemPrice = c(700, 300, 350, 400, 800)
)

result <- subset(items,
                 itemCategory == "Office Supplies" |
                 itemCategory == "Desktop Supplies")

print(result)

items <- data.frame(
    itemCode = c(1001, 1002, 1003, 1004, 1005),
    itemCategory = c("Electronics", "Desktop Supplies",
                     "Office Supplies", "USB", "CD Drive"),
    itemPrice = c(700, 300, 350, 400, 800)
)

item_details <- data.frame(
    itemCode = c(1001, 1002, 1003, 1004, 1005),
    ItemQtyonHand = c(20, 15, 30, 25, 10),
    ItemReorderLvl = c(5, 8, 10, 6, 4)
)

merged_data <- merge(items, item_details, by = "itemCode")

print(merged_data)
