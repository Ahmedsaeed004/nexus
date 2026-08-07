import { gql } from "@apollo/client";


export const CREATE_CLIENT = gql`

mutation CreateClient(
  $name:String!,
  $phone:String,
  $email:String
){

 insert_clients_one(
  object:{
    name:$name,
    phone:$phone,
    email:$email
  }
 ){

  id
  name

 }

}

`;