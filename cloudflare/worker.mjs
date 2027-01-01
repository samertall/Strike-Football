// Deployed separately as strike-football-origin on football.samertall.com/*.
export default {
  async fetch(request) {
    if (!["GET","HEAD"].includes(request.method)) return new Response("Method not allowed",{status:405});
    const path = new URL(request.url).pathname;
    const guide = ["/how-to","/how-to/","/how-to.html","/how-to/index.html"].includes(path);
    if (!guide && path !== "/" && path !== "/index.html") return new Response("Not found",{status:404});
    const headers = new Headers();
    for (const name of ["if-none-match","if-modified-since"]) if (request.headers.has(name)) headers.set(name,request.headers.get(name));
    const upstream = await fetch("https://strike-football-lldn.onrender.com/" + (guide ? "how-to/index.html" : ""), {method:request.method,headers,redirect:"manual"});
    const response = new Response(upstream.body,upstream);
    response.headers.delete("set-cookie");
    response.headers.set("X-Content-Type-Options","nosniff");
    return response;
  }
};
