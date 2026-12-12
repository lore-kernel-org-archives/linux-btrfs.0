Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797105744;
	b=KRuVYUVJhqlQT1ZNKexr3R6q5Xh/rkJovsNiBOomj6dj5LCMnDfD9e3nI2bEDQ8Ua1N0
	 j1LZR0yJlUxNcjff9lxZElvmf7G78fgezEM06sOmWHX2T6xnffaEDKchnq5zkkBV90iFW
	 P991IUg49PacCD7s7hH93Lx3GeBZ6oXTjRX28kPVY7Mt6wnpzl/GJLaxkdAaPthQ9RJtV
	 Du4SeBusTy12RcgrV3ek4H2Iz8Dyv9h+9PHxbpp9BGZ2sywcVi/K3RP3rK1L6VCeNrgoG
	 HX1uQEk07hS9igM5zIqtIVLyvCAjF8t1TwXotmwPIfWrc6OMXOOJQLseLaOu41yjBpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797105744;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=158z8jyzKHQOLDR252CuuvHxRN9Trhd6YgY/W6RJ3ik=;
	b=mJbMMkIz08ApRZYuDRQq8VRgX/ra8JWC+ufMPTJj5UMogN3oOlrER89/t3mZDJNGXrm+
	 Nd4q+90iys4mpX2eHHJVJAVQBJjHmXLJPvzqGh7EmidrygEKoMx9/r372D5VPDVilo4wk
	 OjS9c7AnR0J7//cd858fkXqm7oba0/4iRuIA1bbUGFngbq93QfM7wCTk9gRn+nHy0rD5G
	 LLHnu6lDHhmawpjVBtLAjCFcAN+S8VwB77yA4xB5E6/Svm/ueWsrTY+DiTjbwWETsA3QE
	 AKEYINOo4wU9GJi4dspv0FAPIPtlipgDNG7bJD3ZHWdjsE8J3Ymd4ef2d3cm60NDuCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="KdPk/eiY";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E780D606A33A;
	Sat, 12 Dec 2026 20:02:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KdPk/eiY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C44291F01562;
	Sat, 12 Dec 2026 20:02:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797105743;
	bh=158z8jyzKHQOLDR252CuuvHxRN9Trhd6YgY/W6RJ3ik=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KdPk/eiYBHnToflN2KRod5Xwjton33Z8PAHkKspltMagI9Su/1I9TmIuGUX3sNkgl
	 KbbqXrL6lMrLcKO3nSC6c3r69z0p8nIzBkME4PQXylQS7gaN9VWxFqv4wj/zcXQg5e
	 Yof0nQ4UgCbyIv8uW1lKgm+jRWXZnCbvgQ7GIW01V1rPzp2fXhpTqWH2JFp8aQEJ+e
	 +M+g1KTB8OnaVk4jvjzdl79peUjTNbOxSGcVoajudSlYoVFAX7urt+7W1iZDxehJtT
	 TkxLgWuuWlEnviJr5hjidFUDOpixmpsAvS1W0mbRPXLqCra5CdoEGoG/LJVZ89Seb4
	 Gg/oMGprIA2CQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Yang Xiuwei <yangxiuwei@kylinos.cn>,
	David Sterba <dsterba@suse.com>,
	linux-btrfs@vger.kernel.org,
	Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>,
	Dickson Wu <dickson.wu@certik.com>
Subject: Re: [PATCH 6.18.y] btrfs: don't stash io_uring encoded data across -EAGAIN
Date: Sat, 12 Dec 2026 15:01:56 -0500
Message-ID: <2026-12-12-1-daily-reply-0012@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211-btrfs-uring-618-v1-1-404ea099ed78@certik.com>
References: <20261211-btrfs-uring-618-v1-1-404ea099ed78@certik.com>
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> [PATCH 6.18.y] btrfs: don't stash io_uring encoded data across -EAGAIN
>
> commit 51562a8cb11628d3a5e105b4c347ec5473e5745f upstream.

Queued for 6.18, thanks.

-- 
Thanks,
Sasha
