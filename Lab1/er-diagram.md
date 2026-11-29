
# ER-діаграма інтернет-магазину

## Сутності та зв'язки

```mermaid
erDiagram
    CUSTOMER ||--o{ ORDER : places
    CATEGORY ||--o{ PRODUCT : contains
    ORDER ||--|{ ORDER_ITEM : includes
    PRODUCT ||--o{ ORDER_ITEM : appears_in
    ORDER ||--o| PAYMENT : has

    CUSTOMER {
        int customer_id PK
        string name
        string email
        datetime created_at
    }

    CATEGORY {
        int category_id PK
        string name
    }

    PRODUCT {
        int product_id PK
        string name
        decimal price
        int category_id FK
    }

    ORDER {
        int order_id PK
        int customer_id FK
        datetime created_at
        string status
    }

    ORDER_ITEM {
        int order_item_id PK
        int order_id FK
        int product_id FK
        int quantity
        decimal unit_price
    }

    PAYMENT {
        int payment_id PK
        int order_id FK
        datetime paid_at
        decimal amount
        string status
    }
```

## Пояснення зв'язків

1. CUSTOMER — ORDER: один покупець може оформити багато замовлень.
2. CATEGORY — PRODUCT: одна категорія може містити багато товарів.
3. ORDER — ORDER_ITEM: замовлення містить одну або більше позицій.
4. PRODUCT — ORDER_ITEM: товар може зустрічатися в багатьох позиціях замовлень.
5. ORDER — PAYMENT: замовлення може мати нуль або один платіж.

## Особливості моделі

Сутність ORDER_ITEM є асоціативною сутністю між ORDER та PRODUCT. Вона зберігає кількість товару та його ціну на момент оформлення замовлення.

Атрибут unit_price не залежить від поточної ціни Product.price, оскільки ціна товару може змінюватися з часом.
