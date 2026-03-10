export default () => ({
  port: parseInt(process.env.PORT ?? '3000', 10) || 3000,
  ir_api: process.env.IMAGE_RECOGNITION_API || 'http://localhost:5000',
  ir_api_key: process.env.API_SECRET_KEY || 'secret-key',
  recom_api: process.env.RECOMMENDER_API || 'http://localhost:5001'
});
