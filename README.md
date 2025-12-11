# Dynamic UI Renderer with E-Commerce Cart System (Flutter + BLoC)

This project is a **Dynamic UI Rendering App** built using **Flutter** and **BLoC Architecture**.  
The app reads a **JSON input from the user** and dynamically renders UI components such as:

-  Banner
-  Carousel
-  Text Blocks
-  Video Player
-  Product Grid with Add/Remove Cart
-  Quantity Stepper Counter
-  Full Delete Item
-  Auto Total Calculation

This assignment implements **clean architecture**, **scalable widget design**, and a **runtime dynamic UI system**.

---

##  Features

### ✔ 1. Dynamic JSON-Based UI Rendering
User enters JSON → app parses it → UI renders instantly.

### ✔ 2. Modular Component Architecture
Each widget has:
- its own **model**
- its own **widget**
- and registered inside a **Component Factory**

This makes the system fully scalable.

---

##  Supported Components

| Component Type | Rendered As |
|----------------|-------------|
| `banner` | Rounded image banner |
| `carousel` | Auto-play image slider |
| `text` | Headings / descriptions |
| `video` | Network video player |
| `product_grid` | Modern product cards with cart system |

---

## 🛒 Cart System (E-Commerce Standard)

- Add to cart
- First time shows **Add to Cart button**
- After adding shows **counter UI**
- Increase / decrease quantity
- Delete whole item from cart
- Auto calculate total price
- Beautiful Cart Page UI


---


