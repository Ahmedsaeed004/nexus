import { gql } from "@apollo/client";


export const GET_CLIENTS = gql`

query GetClients {

  clients {
    id
    name
    phone
    email
    created_at
  }

}

`;