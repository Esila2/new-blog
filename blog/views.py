from rest_framework import status
from rest_framework.response import Response
from rest_framework.views import APIView

from .models import Post
from .serializers import PostSerializer


class PostListCreate(APIView):
    queryset = Post.objects.all()
    serializer_class = PostSerializer

    def get(self,request):
        posts = Post.objects.all()
        return Response(PostSerializer(posts, many=True).data)

    def post(self,request):
        serializer = PostSerializer(data=request.data)
        if serializer.is_valid():
            serializer.save()
            return Response(serializer.data, status=status.HTTP_201_CREATED)
        return Response(serializer.errors, status=status.HTTP_400_BAD_REQUEST)
