import React from "react";

import {
    ApolloClient,
    InMemoryCache,
    createHttpLink,
  } from "@apollo/client";
  
  import { ApolloProvider } from "@apollo/client/react";
import { setContext } from "@apollo/client/link/context";
import { useAccessToken } from "@nhost/react";

const httpLink = createHttpLink({
  uri: "https://jokzzaiqvtgglcbuosbd.hasura.eu-west-2.nhost.run/v1/graphql",
});

export function NexusApolloProvider({
  children,
}: {
  children: React.ReactNode;
}) {
  const token = useAccessToken();

  const authLink = setContext((_, { headers }) => ({
    headers: {
      ...headers,
      authorization: token ? `Bearer ${token}` : "",
    },
  }));

  const client = new ApolloClient({
    link: authLink.concat(httpLink),
    cache: new InMemoryCache(),
  });

  return (
    <ApolloProvider client={client}>
    {children}
  </ApolloProvider>
  );
}