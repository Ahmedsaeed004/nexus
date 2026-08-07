import { useAuthenticationStatus } from "@nhost/react";

import Login from "../pages/auth/Login";
import Dashboard from "../pages/dashboard/Dashboard";

import ProtectedRoute from "./ProtectedRoute";

export default function AppRoutes() {
  const {
    isAuthenticated,
    isLoading,
  } = useAuthenticationStatus();

  if (isLoading) {
    return <h2>Loading...</h2>;
  }

  if (!isAuthenticated) {
    return <Login />;
  }

  return (
    <ProtectedRoute>
      <Dashboard />
    </ProtectedRoute>
  );
}
