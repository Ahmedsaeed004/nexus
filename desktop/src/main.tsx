import React from "react";
import ReactDOM from "react-dom/client";
import { BrowserRouter } from "react-router-dom";

import App from "./App";

import { NhostProvider } from "./providers/NhostProvider";
import { NexusApolloProvider } from "./providers/ApolloProvider";

import "./styles/global.css";


ReactDOM.createRoot(
  document.getElementById("root")!
).render(
  <React.StrictMode>
    <BrowserRouter>

      <NhostProvider>
        <NexusApolloProvider>
          <App />
        </NexusApolloProvider>
      </NhostProvider>

    </BrowserRouter>
  </React.StrictMode>
);