import { ReactNode } from "react";
import { useAuthenticationStatus } from "@nhost/react";

type Props = {
  children: ReactNode;
};

export default function ProtectedRoute({
  children,
}: Props) {
  const {
    isAuthenticated,
  } = useAuthenticationStatus();

  if (!isAuthenticated) {
    return null;
  }

  return <>{children}</>;
}