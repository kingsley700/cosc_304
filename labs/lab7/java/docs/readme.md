# Setup

1. Have VS Code and Docker installed and running.

2. Unzip and open the Java folder in VS Code. Run:

```bash
   cd cosc304-java
```

   Or open the `cosc304-java` folder directly in VS Code.

3. Open a terminal in `cosc304-java`. Run:

```bash
   docker compose up -d --build
   docker compose ps
```

4. Open [http://localhost/shop/](http://localhost/shop/) to see the store.

# Walkthrough

(some photos are outdated, however the walkthrough still works)


Open [http://localhost/shop/](http://localhost/shop/).

![Main page](images/1.png)

This is the main page of the shop. Most things cannot be accessed until you log in.

Hit the login button.

![Login](images/2.png)

Enter credentials.

**USER ID:** arnold  
**PASSWORD:** 304Arnold!

After logging in, click Begin Shopping.

![Shopping](images/3.png)

If you click on an item's link, it will bring you to this page. It shows you what the product looks like.

![Product page](images/oops.png)

On either of the above pages, add an item before moving on.

After each item is added, it will bring you here.

![Cart](images/4.png)

Either go back for more or update how much you are getting.

Click on Check Out once you have what you would like and have changed how much you want. Hit Update.

Give me your credit card.

![Checkout](images/5.png)

Hit Place Order.

Review your order details.

![Order page](images/6.png)

Hit Home once you are done.

From Home, click Account Information.

![Account info](images/7.png)

Edit if you like, then go Home.

From Home, click Order Information.

![Order info](images/8.png)

This shows your current order info.

Go back to the main page after you are done.

From Home, click on Warehouse Management.

![Warehouse management](images/9.png)

Here you can select an item and warehouse (only Main is implemented) and add items or change their price. Empty fields are treated as 0.


# executive summary

Big Cooperate Money Laundering is a company founded by two people who stil pay rent. 
We here as a team aim to provide services for the everyday person, including ordering
food, veiwing your current orders, and inputting credit card information. we also have
services for those running the operation, allowing users to manage inventory and veiw 
company info. 



# Other

Features we have completed are in `completed features.txt`.

AI docs and sources are in `AI-Usage.txt`.
