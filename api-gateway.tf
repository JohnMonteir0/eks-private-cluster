resource "aws_apigatewayv2_api" "main" {
  name = "main"
  protocol_type = "HTTP"
}

resource "aws_apigatewayv2_stage" "default" {
    api_id = aws_apigatewayv2_api.main.id

    name = "$default"
    auto_deploy = true
}