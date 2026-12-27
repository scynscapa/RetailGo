-- +goose Up
CREATE TABLE transaction_items (
    id SERIAL PRIMARY KEY,
    item_id INT NOT NULL,
    transaction_id INT NOT NULL,
    quantity INT NOT NULL,
    price DOUBLE PRECISION NOT NULL,
    CONSTRAINT fk_transaction_id
        FOREIGN KEY(transaction_id) 
        REFERENCES transactions(transaction_id),
    CONSTRAINT unique_transaction_item 
        UNIQUE (transaction_id, item_id)
);

-- +goose Down
DROP TABLE transaction_items;