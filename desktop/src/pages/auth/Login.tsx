import React, { useState } from "react";
import { useSignInEmailPassword } from "@nhost/react";
import { nhost } from "../../providers/NhostProvider";

export default function Login() {
  const [email, setEmail] = useState("");
  const [password, setPassword] = useState("");

  const {
    signInEmailPassword,
    isLoading,
    error,
  } = useSignInEmailPassword();
  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault();
  
    const result = await nhost.auth.signIn({
      email: email.trim(),
      password,
    });
  
    console.log(result);
  };
  return (
    <div>
      <h1>Nexus Management System</h1>

      <form onSubmit={handleSubmit}>
        <input
          type="email"
          placeholder="Email"
          value={email}
          onChange={(e) =>
            setEmail(e.target.value)
          }
        />

        <input
          type="password"
          placeholder="Password"
          value={password}
          onChange={(e) =>
            setPassword(e.target.value)
          }
        />

        <button disabled={isLoading}>
          {isLoading ? "Loading..." : "Login"}
        </button>
      </form>

      {error && (
        <p>{error.message}</p>
      )}
    </div>
  );
}