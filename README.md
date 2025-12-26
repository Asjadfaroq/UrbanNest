# UrbanNest

**UrbanNest** is a modern real estate platform designed to simplify the process of buying, selling, and renting properties. With features like interactive maps and 360° virtual tours, UrbanNest provides an immersive experience for users.

## Features

- **Role-Based Access**: Specialized dashboards for Admins, Buyers, and Sellers.
- **Virtual Tours**: Explore properties with 360° panoramic views.
- **Interactive Maps**: Locate properties easily using integrated maps.
- **Secure Authentication**: Robust signup and login system using JWT.
- **Property Management**: Easy listing and management of properties.

## Tech Stack

- **Frontend**: React, Vite, Material UI, Redux Toolkit
- **Backend**: Node.js, Express.js, MongoDB
- **Authentication**: JWT (JSON Web Tokens)

## Getting Started

### Prerequisites

- Node.js installed
- MongoDB installed and running

### Installation

1.  **Clone the repository:**
    ```bash
    git clone https://github.com/Asjadfaroq/urbannest.git
    cd urbannest
    ```

2.  **Quick Setup (Recommended):**
    Run the automated setup script to install dependencies and configure the environment.
    ```bash
    ./setup.sh
    ```

    *Alternatively, you can install dependencies manually:*

    **Install Server Dependencies:**
    ```bash
    cd urbannest-api
    npm install
    ```

    **Install Client Dependencies:**
    ```bash
    cd ../urbannest-web
    npm install
    ```

### Configuration

If you used `./setup.sh`, a default `.env` file was created for you in `urbannest-api`.
Otherwise, create a `.env` file in the `urbannest-api` directory manually:

```env
PORT=5000
MONGO_URI=mongodb://localhost:27017/urbannest
JWT_SECRET=your_jwt_secret
```

### Running the Application

**One-Command Start (Recommended):**
```bash
./start-application.sh
```

*Or start them manually:*

1.  **Start the Server:**
    ```bash
    cd urbannest-api
    npm run dev
    ```

2.  **Start the Client:**
    ```bash
    cd urbannest-web
    npm run dev
    ```

## License

This project is open source and available under the [MIT License](LICENSE).
