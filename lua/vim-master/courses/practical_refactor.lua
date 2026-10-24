return {
  id = "practical_refactor",
  problems = {
    {
      id = "refactor_01",
      filetype = "csharp",
      cursor = { 1, 0 },
      initial = "public void Handle(Request req) {\n    Execute(req);\n}",
      target = "public void Handle(Context ctx, Request req) {\n    Execute(ctx, req);\n}",
      ideal_keys = "f(aContext ctx, <Esc>jf(actx, <Esc>",
      ideal_count = 24,
    },
  },
}
