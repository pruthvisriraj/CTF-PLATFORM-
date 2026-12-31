import { redirect } from "next/navigation";
import { getIdentity } from "@/lib/auth";
import { LoginForm } from "./login-form";

export default async function LoginPage({ searchParams }: { searchParams: Promise<{ next?: string }> }) {
  const { next } = await searchParams;
  const id = await getIdentity();
  if (id) redirect(next && next.startsWith("/") ? next : "/join");
  return (
    <div className="container max-w-md py-12">
      <LoginForm next={next ?? "/join"} />
    </div>
  );
}
