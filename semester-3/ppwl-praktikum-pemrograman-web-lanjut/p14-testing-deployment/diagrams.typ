// Diagram deployment P14. Node memakai ukuran tetap dari komponen flow/dnode.

#import "@atalariq/lab-report:5.0.0": dnode, flow, edge

#let deploy-flow() = flow(
  dnode((0, 0), [Browser], sub: [port 8080]),
  edge((0, 0), (0, 1), "-|>"),
  dnode((0, 1), [Container app], sub: [nginx + php-fpm]),
  edge((0, 1), (0, 2), "-|>"),
  dnode((0, 2), [Container db], sub: [MariaDB 11]),
  edge((0, 1), (1, 1), "-|>"),
  dnode((1, 1), [Container queue], sub: [queue:work]),
  edge((1, 1), (0, 2), "-|>"),
)
