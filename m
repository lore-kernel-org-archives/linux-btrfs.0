Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796969341;
	b=pj/mL8/NjKKRIdm6mSU7LQDWSZJ1FW0OEfkPT6BMM8GziGJKwHryeLBe6GYJ03HfeOdF
	 YGfduDAPwq5mdAC9Z8TneGBNWpA3FoyJhQvIY9E2bmKlTrTE1vEkKSqfcs8gA+I9AxwPd
	 xyKV/1U/KjPdsKwwkN6RmpqjKxS1mW5XvvBO4lWjbH7m1Wvmok/nvQXTGgEuXPh/OpPBA
	 lBf4nUGgeZiV0n3zsKpJRqt1HbAWvPIwV6LykG9EdNs8q0FZp54WR2RlK982uw2jpiYfV
	 iq9oJBhSpKs61u5EEyPgVrzd2ATw+2e3McyXBT7Wy9H58OP5y1/ehc6ZUkXYKRkh9HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796969341;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=C3Xvj9L1aLQ2Ikx+dexwtqwOZVz69dkg71mNHAqVtQ4=;
	b=UHXW8d9ErO9EVEn014BVnvnYZmbst41jobmabpLygfpupezV34IGo3iUChL4NYd7Joa7
	 Hitd7RBGclUc4NnL/9hla6fjHq8NqjBWYwhoTTl/WfuJNJu3FlCtx9aAtmBA38AsexXiN
	 2yIrBVCwk658cLWS1ge9BlUypHqv6V4S5qKo4bCIaUvQo3NNN6WnSHvZ9+Wta9JSQoRIq
	 WaFik1E4f2+0vpQ9cOQvLZR3eIhzxkWhXyaQfA0IdM0llp+mvzu2VVZiMusrz12vQ/s/V
	 dYo1l+qYfcGQdQIYCJtQ5k5AhfMLLye0YJ9PmpUDXdZFhbA+nRmcVQB93dGPnch/2ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b="gZ/xguTN";
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AC27606A33B;
	Fri, 11 Dec 2026 06:09:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AC27606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gZ/xguTN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=C3Xvj9L1aLQ2Ikx+dexwtqwOZVz69dkg71mNHAqVtQ4=; b=gZ/xguTNRPMpfLMGSFyYGuqBv0
	y+qd388bgzw4/A+P8uNew8Hm+XNOKtdnbeNqbXHzQyP8LFi4ybGxl1rQheCL4Z+2iCDE9iSuM+pm7
	143cqEl6NFG1GQH8NTwBmEdm6WQ74GOazpZmGw6jCsigHr/HoGuwGiDABTrJIaIk4OaTnq9SGj7T0
	9kuNtsH3os2/xpb31DjkiUToTyC2DysXWkWxbaLxNH9odvTi7mWgufzJ41KS+MihJ9FPhmJXOpiAX
	OSCt/n6XluM0gTgcmhrelD3QFy4TLPXOv9X3ATIUBnpHuK10+T2xNT66sMaLhsOKpE0+aENSNfyIa
	X3VV7RcQ==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbtoS-0000000HNOm-2R4c;
	Fri, 11 Dec 2026 06:09:00 +0000
Date: Thu, 10 Dec 2026 22:09:00 -0800
From: Christoph Hellwig <hch@infradead.org>
To: Johannes Thumshirn <johannes.thumshirn@wdc.com>
Cc: Zorro Lang <zlang@kernel.org>, Filipe Manana <fdmanana@suse.com>,
	linux-btrfs@vger.kernel.org, fstests@vger.kernel.org
Subject: Re: [PATCH] btrfs/364: skip on zoned devices
Message-ID: <axuTfAxdezsOSsIM@infradead.org>
References: <20261209115628.3153472-1-johannes.thumshirn@wdc.com>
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
In-Reply-To: <20261209115628.3153472-1-johannes.thumshirn@wdc.com>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

On Wed, Dec 09, 2026 at 12:56:28PM +0100, Johannes Thumshirn wrote:
> BTRFS on zoned devices does not allow the NOCOW mount option to be set,
> so the test is always failing.
> 
> Simply skip the test when $SCRATCH_DEV is zoned.

Is that the right check?  Shouldn't the test also be skipped when
using the zoned allocator on a conventional device?

