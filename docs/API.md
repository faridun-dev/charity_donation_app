# Sadaqa API Documentation

API documentation for the Sadaqa donation application.

- **Base URL:** `https://donate.thessh.ru`
- **Version:** 1.0.0
- **Contact:** support@sadaqa.com
- **Source:** Generated from the [Swagger/OpenAPI spec](https://donate.thessh.ru/docs?api-docs.json) at `https://donate.thessh.ru/api/documentation`

## Authentication

Most endpoints require a bearer token obtained from `/api/login` or `/api/register`.

```
Authorization: Bearer <access_token>
```

Token type is always `Bearer` (Laravel Sanctum personal access token).

## Table of Contents

- [Authentication](#authentication-endpoints)
  - [POST /api/register](#post-apiregister)
  - [POST /api/login](#post-apilogin)
  - [POST /api/logout](#post-apilogout)
  - [GET /api/user](#get-apiuser)
- [Subscriptions](#subscriptions)
  - [GET /api/subscriptions/plans](#get-apisubscriptionsplans)
  - [GET /api/subscriptions/plans/{planId}](#get-apisubscriptionsplansplanid)
  - [POST /api/subscriptions/subscribe](#post-apisubscriptionssubscribe)
  - [GET /api/subscriptions](#get-apisubscriptions)
  - [GET /api/subscriptions/active](#get-apisubscriptionsactive)
  - [GET /api/subscriptions/{subscriptionId}](#get-apisubscriptionssubscriptionid)
  - [POST /api/subscriptions/{subscriptionId}/cancel](#post-apisubscriptionssubscriptionidcancel)
  - [POST /api/subscriptions/{subscriptionId}/resume](#post-apisubscriptionssubscriptionidresume)
  - [POST /api/subscriptions/{subscriptionId}/change-plan](#post-apisubscriptionssubscriptionidchange-plan)
  - [POST /api/subscriptions/{subscriptionId}/retry-charge](#post-apisubscriptionssubscriptionidretry-charge)
- [Wallet](#wallet)
  - [GET /api/wallet/balance](#get-apiwalletbalance)
  - [POST /api/wallet/deposit](#post-apiwalletdeposit)
  - [POST /api/wallet/withdraw](#post-apiwalletwithdraw)
  - [GET /api/wallet/transactions](#get-apiwallettransactions)

---

## Authentication Endpoints

### POST /api/register

Register a new user.

**Auth required:** No

**Request body**

| Field | Type | Required | Example |
|---|---|---|---|
| `name` | string | yes | `John Doe` |
| `email` | string (email) | yes | `john@example.com` |
| `password` | string | yes | `password123` |
| `password_confirmation` | string | yes | `password123` |

**Responses**

- `201 Created` — User registered successfully
  ```json
  {
    "success": true,
    "message": "User registered successfully",
    "data": {
      "user": { "name": "John Doe", "email": "john@example.com" },
      "wallet": { "balance": 0, "formatted_balance": "0.00" },
      "access_token": "1|DEdPM6Ccq1UNfEyWzwxjvJcQ0IqP90vWHDDBK811770deea8",
      "token_type": "Bearer"
    }
  }
  ```
- `422 Unprocessable Entity` — Validation error

---

### POST /api/login

Login user.

**Auth required:** No

**Request body**

| Field | Type | Required | Example |
|---|---|---|---|
| `email` | string (email) | yes | `john@example.com` |
| `password` | string | yes | `password123` |

**Responses**

- `200 OK` — Login successful
  ```json
  {
    "success": true,
    "message": "Login successful",
    "data": {
      "user": { "name": "John Doe", "email": "john@example.com" },
      "wallet": { "balance": 150.5, "formatted_balance": "150.50" },
      "access_token": "2|L3B7HNm9g5I1wWcjuRQG4xFDsXSvU6qX1x3toLFl4457f7c0",
      "token_type": "Bearer"
    }
  }
  ```
- `422 Unprocessable Entity` — Invalid credentials

---

### POST /api/logout

Logout user (revokes the current access token).

**Auth required:** Yes (bearer token)

**Responses**

- `200 OK` — Logged out successfully
- `401 Unauthorized` — Unauthenticated

---

### GET /api/user

Get the currently authenticated user.

**Auth required:** Yes (bearer token)

**Responses**

- `200 OK`
  ```json
  {
    "success": true,
    "data": {
      "user": { "name": "John Doe", "email": "john@example.com" },
      "wallet": { "balance": 150.5, "formatted_balance": "150.50" }
    }
  }
  ```
- `401 Unauthorized` — Unauthenticated

---

## Subscriptions

### GET /api/subscriptions/plans

Get available donation subscription plan(s).

**Auth required:** Yes (bearer token)

**Responses**

- `200 OK`
  ```json
  {
    "success": true,
    "data": [
      {
        "id": 1,
        "name": "1 Somon",
        "slug": "1_somon",
        "description": "Monthly donation subscription of 1 Somoni",
        "amount": 1,
        "formatted_amount": "1.00",
        "billing_period": "monthly",
        "billing_interval": 1,
        "trial_days": 0,
        "is_active": true
      }
    ]
  }
  ```

---

### GET /api/subscriptions/plans/{planId}

Get the details of a specific donation subscription plan.

**Auth required:** Yes (bearer token)

**Path parameters**

| Name | Type | Required | Example |
|---|---|---|---|
| `planId` | integer | yes | `1` |

**Responses**

- `200 OK`
  ```json
  {
    "success": true,
    "data": {
      "id": 1,
      "name": "1 Somon",
      "slug": "1_somon",
      "amount": 1,
      "billing_period": "monthly"
    }
  }
  ```
- `404 Not Found` — Plan not found

---

### POST /api/subscriptions/subscribe

Subscribe to the monthly donation (1 Somon). Creates a monthly donation subscription. Starts immediately with no trial period — the first charge happens right away.

**Auth required:** Yes (bearer token)

**Request body**

| Field | Type | Required | Example | Notes |
|---|---|---|---|---|
| `plan_id` | integer | yes | `1` | Always use `1` for the 1 Somon donation plan |

**Responses**

- `201 Created` — Subscription created and first payment charged successfully
  ```json
  {
    "success": true,
    "message": "Subscription created successfully",
    "data": {
      "id": 1,
      "user_id": 1,
      "status": "active",
      "next_billing_date": "2025-12-06 10:00:00",
      "started_at": "2025-11-06 10:00:00",
      "plan": { "name": "1 Somon", "amount": 1 }
    }
  }
  ```
- `400 Bad Request` — Subscription creation failed (insufficient balance or duplicate subscription)
  ```json
  { "success": false, "message": "Insufficient wallet balance" }
  ```

---

### GET /api/subscriptions

Get the current user's donation subscription(s).

**Auth required:** Yes (bearer token)

**Responses**

- `200 OK`
  ```json
  {
    "success": true,
    "data": [
      {
        "id": 1,
        "status": "active",
        "next_billing_date": "2025-12-06 10:00:00",
        "started_at": "2025-11-06 10:00:00",
        "plan": { "name": "1 Somon", "amount": 1 }
      }
    ]
  }
  ```

---

### GET /api/subscriptions/active

Get the current user's active donation subscription.

**Auth required:** Yes (bearer token)

**Responses**

- `200 OK`
  ```json
  {
    "success": true,
    "data": [
      { "id": 1, "status": "active", "next_billing_date": "2025-12-06 10:00:00" }
    ]
  }
  ```

---

### GET /api/subscriptions/{subscriptionId}

Get a specific subscription by ID.

**Auth required:** Yes (bearer token)

**Path parameters**

| Name | Type | Required |
|---|---|---|
| `subscriptionId` | integer | yes |

**Responses**

- `200 OK` — Subscription retrieved successfully
- `404 Not Found` — Subscription not found

---

### POST /api/subscriptions/{subscriptionId}/cancel

Cancel a donation subscription. No more charges will be made.

**Auth required:** Yes (bearer token)

**Path parameters**

| Name | Type | Required | Example |
|---|---|---|---|
| `subscriptionId` | integer | yes | `1` |

**Request body**

| Field | Type | Required | Example |
|---|---|---|---|
| `reason` | string | no | `Changed my mind` |

**Responses**

- `200 OK` — Donation subscription cancelled successfully
  ```json
  {
    "success": true,
    "message": "Subscription cancelled successfully",
    "data": { "id": 1, "status": "cancelled", "cancelled_at": "2025-11-06 10:00:00" }
  }
  ```
- `400 Bad Request` — Cancellation failed

---

### POST /api/subscriptions/{subscriptionId}/resume

Resume a cancelled donation subscription. The first payment is charged immediately.

**Auth required:** Yes (bearer token)

**Path parameters**

| Name | Type | Required | Example |
|---|---|---|---|
| `subscriptionId` | integer | yes | `1` |

**Responses**

- `200 OK` — Donation subscription resumed and charged successfully
  ```json
  {
    "success": true,
    "message": "Subscription resumed successfully",
    "data": { "id": 1, "status": "active", "next_billing_date": "2025-12-06 10:00:00" }
  }
  ```
- `400 Bad Request` — Resume failed (insufficient balance)

---

### POST /api/subscriptions/{subscriptionId}/change-plan

> Exists in the API but is not applicable — there is currently only a single plan (1 Somon).

**Auth required:** Yes (bearer token)

**Path parameters**

| Name | Type | Required | Example |
|---|---|---|---|
| `subscriptionId` | integer | yes | `1` |

**Request body**

| Field | Type | Required | Example |
|---|---|---|---|
| `new_plan_id` | integer | yes | `1` |

**Responses**

- `200 OK` — Plan changed successfully
- `400 Bad Request` — Plan change failed

---

### POST /api/subscriptions/{subscriptionId}/retry-charge

Retry a failed donation charge. Use this when a monthly charge fails due to insufficient balance — add funds to the wallet first, then retry.

**Auth required:** Yes (bearer token)

**Path parameters**

| Name | Type | Required | Example |
|---|---|---|---|
| `subscriptionId` | integer | yes | `1` |

**Responses**

- `200 OK` — Donation charge successful
  ```json
  {
    "success": true,
    "message": "Subscription charge successful",
    "data": { "id": 1, "status": "active" }
  }
  ```
- `400 Bad Request` — Charge failed (still insufficient balance)
  ```json
  { "success": false, "message": "Charge failed: Insufficient wallet balance" }
  ```

---

## Wallet

### GET /api/wallet/balance

Get the current wallet balance.

**Auth required:** Yes (bearer token)

**Responses**

- `200 OK`
  ```json
  {
    "success": true,
    "data": { "balance": 100.5, "formatted_balance": "100.50" }
  }
  ```

---

### POST /api/wallet/deposit

Deposit money into the wallet.

**Auth required:** Yes (bearer token)

**Request body**

| Field | Type | Required | Example |
|---|---|---|---|
| `amount` | number | yes | `100.5` |
| `payment_method` | string | no | `stripe` |
| `transaction_reference` | string | no | `txn_123456` |
| `description` | string | no | `Top up via credit card` |

**Responses**

- `201 Created` — Wallet topped up successfully
  ```json
  {
    "success": true,
    "message": "Wallet topped up successfully",
    "data": {
      "balance": 100.5,
      "formatted_balance": "100.50",
      "amount_deposited": 100.5
    }
  }
  ```

---

### POST /api/wallet/withdraw

Withdraw money from the wallet.

**Auth required:** Yes (bearer token)

**Request body**

| Field | Type | Required | Example |
|---|---|---|---|
| `amount` | number | yes | `50` |
| `description` | string | no | `Withdrawal for purchase` |

**Responses**

- `200 OK` — Withdrawal successful
- `400 Bad Request` — Insufficient balance

---

### GET /api/wallet/transactions

Get the wallet transaction history.

**Auth required:** Yes (bearer token)

**Responses**

- `200 OK`
  ```json
  {
    "success": true,
    "data": {
      "current_balance": 100.5,
      "transactions": [
        {
          "id": 1,
          "type": "deposit",
          "amount": 100.5,
          "balance": 100.5,
          "created_at": "2025-10-27 12:00:00"
        }
      ]
    }
  }
  ```

---

## Notes

- All endpoints marked "Auth required: Yes" expect an `Authorization: Bearer <token>` header.
- Monetary amounts are returned both as raw `number` (`amount`/`balance`) and as a pre-formatted string (`formatted_amount`/`formatted_balance`).
- There is currently only one subscription plan (`1 Somon`, id `1`); the `change-plan` endpoint exists for future multi-plan support but is not used yet.
