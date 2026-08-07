import {
    NhostClient,
    NhostProvider as Provider
  } from "@nhost/react";
  
  import { ENV } from "../env";
  
  export const nhost = new NhostClient({
    subdomain: ENV.NHOST_SUBDOMAIN,
    region: ENV.NHOST_REGION,
  });
  
  export function NhostProvider({
    children,
  }: {
    children: React.ReactNode;
  }) {
    return <Provider nhost={nhost}>{children}</Provider>;
  }