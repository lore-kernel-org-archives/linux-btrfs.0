Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797387674;
	b=XPisxZY6IEf+e29MsBA45hVhMLoAKEnXPkS7/nZaQYLtAXjm6/mZv75mnLHp2A7YjvBs
	 70lkTc9gfheA3CT3gdjDlobRCiJI6uKFkbzQzxEDjDpjrnYSqi45ryXNGVv0ZmL1Zy0VL
	 ON3NiHrg3aCrwWGwPvV3lDqzgbjdlURpYVC9+ImRxa6wRkzG8RoGAS2zRiK9D0N/jycgz
	 BygRnPjm5MqWI8KlLwG0Ln+e4ArYxKuN1OiYQNa69Z/2WnZ+J3WrUBkEnMr/vhGZOD+2v
	 GVyHD4mTh8hRmgFfw5ozm1ySkdKM9FNs0UrdEHPqkV5tZgvdIWpsQ+89qV+dHq770+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797387674;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Ro/iBizD97k/6BibfDcYEvgVJJGwMk0cG9foYnuh52M=;
	b=l3l2x7Hs/WT2SMnfu5tBWvl3RckwgALmk9Z+IVOj7sgKmhS3/EAaMjw1gBlAjLzwyBQK
	 +4070djVdW+nwA6G5oocPFRTKUpvFbZX+kq8u9hLTzbIZXVeZ+ho69fvo3e29lt7BllTx
	 S8R0O5Oz+GG9TfVfR4iRykkANNYJm3jwRudNaGomm+rTuq4GVpC/zMaL6uK+uPefCtGbx
	 F5mZ6XFk0yN/mNbO23X9bzgA4nEEFCjl6ShV94DiFjVTiMOTfuLAM+5XGG+Hicz3q9y9x
	 hlOqPzEOZE4FcCVJZ7GUL13ErlqB5b8CeoY2LbUYoRFPUg4RT7oJqdmGr8//Q1UqC1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b4hJGdXJ;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 272C2606A321
	for <linux-btrfs@vger.kernel.org>; Wed, 16 Dec 2026 02:21:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 272C2606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b4hJGdXJ
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4aa5833c263so1062669f8f.2
        for <linux-btrfs@vger.kernel.org>; Tue, 15 Dec 2026 18:21:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797387672; x=1797992472; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ro/iBizD97k/6BibfDcYEvgVJJGwMk0cG9foYnuh52M=;
        b=b4hJGdXJ5F5IaGMkmU4H9jtDAPNCrinWtNeFpUYj94D2vkSxjguDKRLFubZZdj36rs
         6IoRf8YEVgnSPzzGwGVwU+0mP4teeOtzRE6Gssf86poqYSlaJS5Keq7EdIHow3GbPpcl
         HM8IUgPJF7w7viCt0hrZFH3/i0dU+lAzArqZcyZHciu6pwyaa6gt6CfBZlke8f40p4Ri
         FU2yNoT/cV6k5CMUgtpH9cayL9i7Mt80WviHHkj2WKuogpBi7LT97xJVpnaK/c0HGZs4
         JvXpRNo4Z4vE68pWT7sR+iBGBKx4cM7IWLaKgDxk5YS2vnH/QmGq3EfpJCS3EKJ/hCXZ
         Wdnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797387672; x=1797992472;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ro/iBizD97k/6BibfDcYEvgVJJGwMk0cG9foYnuh52M=;
        b=jFXOaetRHAmd2nN566SK350wvXnxIcXsq6KeBFgi6HBewgyi4HrWXUkSVfGxFveHDy
         HHa3HZqpDsVu/wp2VIKXO/rxDKaR06/QeNfe+y2Qcqurg6zVLg9fZEbEALu+Q4xFdJqV
         B0Psd6zgsb2+qz14b2+dxuiA575prEfauBHVoLWGTxKfNEg7+KKyz6ZG1s6t0n/ZJP6n
         hlxi4OhPL4c17yWeGbNRKwXu/jpRPjYDkfoLuHzPHm4NGkuETBFOUlenUqw+YYbGPtSl
         XN3OGam/ai1br8HlFjUUqeCG5exAEnCLIqo3dRMjvY4oe07nKWW05OPpruK0kmQg9qoF
         t1QQ==
X-Gm-Message-State: AB4q+uEjMn4if1wwnu19r5oY3A9BoOtCzIQbUNvPlkyyRBh/vGGewqWS
	8QbLifFGFOamuFtgzpY6bHfJ3T3RX4YoLeAJSFFKh2+DkY6Q5x/sUcHA
X-Gm-Gg: AZFdTZegnCyphXWJGkuDhnmIzB8rvuhpc7DsXHwx9ARlQS+nO7cR5bwE8quBqdhlmlE
	ha3rerRT0npoxaPHahWNxBYp1T1iDO3od95f5ZFDoKxeoyHRLT9n/q9kN/HwLCaMD8at+KEmAUp
	kZCe3/Chv0CS1R2k5fkejoeCXyBo7o+ctyVgKYvL1uYQAPSF1I7aqUK0BYUktemaukDdMrf/EtD
	08Dxk5LgeDIECELy3RnnlTDd25aMzuKQ/91ny2YzvEhvy4M/EYLk3wCPVC3GKLq483s0BcrL9f5
	QU2/eHlbytIhJtsucm8hzu8IRFjbkxc2OilyYsrt8G2p36TW8XguhKqPwyeqDB7APuYVQh9z8Aw
	hr5bLPfbwYVRX1C19nIr7Tc1Whs7c2KBrAicjCTy15j2Wftx1tn98p80WXAxLxcrZAuSKWBkHAQ
	dF5yfl9M3GcDiF50ETHPGSXd16HXLeAX43H3rHuxEVkDBxs9KXRlIZW/mTfYY/uHWNkBgPdIFZ2
	8n0Uu9vs4l0YBYBLI+nJAKzeEJBsnayoCI+m8kb77nwGFNAhLvySeZdZXj97BP1hxVDJHtTqS1p
	0kyrsV2R7142nFxa4PLZT/4OuPt6cmFf41mpdUJEMKxwtL2oCbFRAt+VueYkAB55QFlnSZ2gzSP
	x7unFZnvwUCm5YOM+zc7pAtO39nuO/D3ALLo1xK8yLigWuNJVvqXVhXFBYhuanfOtPbQQVB3CpJ
	WgDZkRF9IdVlw=
X-Received: by 2002:a05:6000:26c9:b0:4bc:5a78:9d9 with SMTP id ffacd0b85a97d-4ea7f856b96mr1092150f8f.55.1797387672294;
        Tue, 15 Dec 2026 18:21:12 -0800 (PST)
Received: from ?IPV6:2003:104:8f02:9100:90c7:d3cd:99f0:854f? (p200301048f02910090c7d3cd99f0854f.dip0.t-ipconnect.de. [2003:104:8f02:9100:90c7:d3cd:99f0:854f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea554761dbsm2267474f8f.0.2026.12.15.18.21.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 18:21:11 -0800 (PST)
Message-ID: <30e14803-02d1-4426-b620-6ecf3451387d@gmail.com>
Date: Wed, 16 Dec 2026 03:21:11 +0100
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: "Saverio M." <saverio.pub2@gmail.com>
Subject: Re: [PATCH v4 2/2] btrfs: always bounce direct reads for inodes with
 data checksum
To: Qu Wenruo <wqu@suse.com>
Cc: linux-btrfs@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 linux-xfs@vger.kernel.org
References: <cover.1796980162.git.wqu@suse.com>
 <44f8a0e51ade16834e057e2a2bda78873f023177.1796980162.git.wqu@suse.com>
Content-Language: en-US
In-Reply-To: <44f8a0e51ade16834e057e2a2bda78873f023177.1796980162.git.wqu@suse.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On Fri, 11 Dec 2026 19:45:08 +1030, Qu Wenruo wrote:
> A false csum mismatch does not only output warnings, but also increases
> the device read error counter, which is persistent thus should be avoided.

Hi, thanks for pointing me to this patch :)

On Btrfs RAID1, I found that the same race can cause read repair to
write bad data back to a previously good mirror.

On a 7.3.9 build, I ran 20,000 pairs of O_DIRECT reads into separate
buffers without a single checksum failure. I then ran concurrent reads
that shared a destination page. When I repeated the original test with
separate buffers, Btrfs detected and repaired bad copies. Every block
still had at least one good copy.

I included the reproducer and console log in my report [1].

Regards,
Saverio M.

[1] 
https://lore.kernel.org/linux-btrfs/e8c6bb47-b218-4f8e-a7c3-ab0df4df5e99@gmail.com/
