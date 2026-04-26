resource "aws_security_group" "vpc_link" {
    name = "vpc-link"
    vpc_id = module.vpc.vpc_id

    egress {
        from_port = 0
        to_port = 0
        protocol = "-1"
        cidr_blocks = [ "0.0.0.0/0" ]
    }
}

resource "aws_apigatewayv2_vpc_link" "eks" {
  name = "eks"
  security_group_ids = [aws_security_group.vpc_link.id]
  subnet_ids = module.vpc.private_subnets
}

resource "aws_apigatewayv2_integration" "eks" {
  api_id = aws_apigatewayv2_api.main.id

  integration_uri = "arn:aws:elasticloadbalancing:sa-east-1:107363237542:listener/net/ad2a211ada1b3442aaa8cca0722916d1/10451a3647ec5135/41f9c0fa81e256aa" # NLB Listener ARN
  integration_type = "HTTP_PROXY"
  integration_method = "ANY"
  connection_type = "VPC_LINK"
  connection_id = aws_apigatewayv2_vpc_link.eks.id
}

resource "aws_apigatewayv2_route" "get_giropops" {
  api_id = aws_apigatewayv2_api.main.id

  route_key = "ANY /{proxy+}"
  target = "integrations/${aws_apigatewayv2_integration.eks.id}"
}

resource "aws_apigatewayv2_route" "root" {
  api_id    = aws_apigatewayv2_api.main.id
  route_key = "ANY /"
  target    = "integrations/${aws_apigatewayv2_integration.eks.id}"
}

output "base_url" {
  value = aws_apigatewayv2_api.main.api_endpoint
}
