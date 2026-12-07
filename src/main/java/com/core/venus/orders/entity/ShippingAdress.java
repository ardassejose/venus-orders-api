package com.core.venus.orders.entity;

import jakarta.persistence.Column;
import jakarta.persistence.Embeddable;

@Embeddable
public record ShippingAdress (
    @Column(name = "shipping_zip", nullable = false, length = 16) String zip,
    @Column(name = "shipping_street", nullable = false, length = 255) String street,
    @Column(name = "shipping_number", nullable = false, length = 20) String number,
    @Column(name = "shipping_complement", length = 100) String complement,
    @Column(name = "shipping_city", length = 100) String city,
    @Column(name = "shipping_state", length = 2)String state
) { }
