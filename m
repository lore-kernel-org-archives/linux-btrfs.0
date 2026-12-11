Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796969442;
	b=2z0M0otLq3/jsJjX966Ivvwlv7F3YEHVfaCK5S+pcIU83TUOJb2XB+3MMr+YUg2NJQT8
	 NwBhp3j57s2JzFGnCVlF2diQ/JdTMqPzTPXjJLWF6PTPX1L3pBigETa/dpw58m6zNBN9j
	 dNWyzdnwTsN+OkAwwIDGLRQ+b2rPIPKkOOVGtBNf2VMEIBZF4iLJhqILX4stcUxUEIxgK
	 XqfzdqZuWXsDSLTO9/BUNZKi0kPHDLNOAQxamRKzwZFH1YZbOueof/pi2gwVLPaO2YDPp
	 d283vnra4s8SooJmBmy/VJQEIbm1ur3Gf83CyS1zTLf2R0nqmmqKF7CPMgD9i9l3yFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796969442;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=2NKHnhzGYQ1jMyYGaQ0G9dCXL3Rlen2bdocTnys6Ks8=;
	b=GmvY5PKJTFWNISu50JgtZ6dp9U6knWbKn4P5ksJF2ATvyIO/QbS0/85gOOSK+/W9ih6t
	 52gO6YGdTpM/MplQiVHvYlpLRS9sIG+DguXX4L9VLNwvf3/vGw/6sSCBreZgLf2Q26IAf
	 c0BKkKsFj4Tyn7DGQPwbvbAPz6uyEPybzST++5H10SPSE7AZFo+hbd5qkxdaA3wpaFSj5
	 +0zP1d5ukMJv+ib7AlACq7BeSvVINb/xS3aw67s+a9k7L8ryOgrclaMhFnmBvV6nji6+b
	 2JfYN0hgs8xKbkN5JIl3xBvOddQLouhO0+HveWtzKXgCEXREQZh3X8rede+O97nJRDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OatOQzvd;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FDC3606A33F;
	Fri, 11 Dec 2026 06:10:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FDC3606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OatOQzvd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=2NKHnhzGYQ1jMyYGaQ0G9dCXL3Rlen2bdocTnys6Ks8=; b=OatOQzvdGX+4yV+uR5iChS2qaz
	LxpTcpTuY1VFaa9Wp4RTAoDn28LAujvHW1v010CuSOz6+6MAKuhdDifOLjF/yoNT3m7JB68OOxth6
	drzlB8zxmzpf7bafgTYAnz/jl6R5OB3yW6Cutf20qoF0oE9gkhD90VIlj8jWLHeYY1yPhWBYLOIBK
	JOnJN+HjF6d0wGhPFP+zjrcddlrlF42mXmlktCTR9MLSz366KvLV45HInTU5bICbAek7aZVhF3Ciq
	utaCrvMEPTllPwyeAobBruPFjiDzLliYPY42BLQrAyJrmEFWKvFHdHzZYKaRqIKp9yo0vMq4tbuRE
	BFDi6u3Q==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbtq5-0000000HOHa-2I9J;
	Fri, 11 Dec 2026 06:10:41 +0000
Date: Thu, 10 Dec 2026 22:10:41 -0800
From: Christoph Hellwig <hch@infradead.org>
To: ernest.borowski.git@proton.me
Cc: fstests@vger.kernel.org, linux-btrfs@vger.kernel.org,
	Zorro Lang <zlang@kernel.org>, Anand Jain <asj@kernel.org>,
	Filipe Manana <fdmanana@suse.com>
Subject: Re: [PATCH v3 2/4] generic: test that a reflink starting with a hole
 keeps the block count
Message-ID: <axuT4VS6k8hPo8lS@infradead.org>
References: <20261208-btrfs-dio-cow-rewrite-v3-0-2d3a7df21a38@proton.me>
 <20261208-btrfs-dio-cow-rewrite-v3-2-2d3a7df21a38@proton.me>
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208-btrfs-dio-cow-rewrite-v3-2-2d3a7df21a38@proton.me>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

Looks good modulo the sashiko nit about using _get_file_block_size.

