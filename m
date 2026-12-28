Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798449741;
	b=nuRlbhPqTo8432QsDnA8Ykk/qqIPCHfTgugpwyMZSTWkBWG99Guef2PBTjeomWE8lVKD
	 BjlPL73ZCndPQ8Ag3mzrtpU4kRYR0Whv0EyVgeIVCG9cD+6MG/jdx5mhk/0gPDyR8FC/3
	 aMj1dPKpBr5Y/jxDfTY1YIH/BJooFW9KmVkeRIlZohlWGljGLVy2giLzO6MTBYawvR89w
	 4s/PFrfl0Wo2vFCccwuZR70oFw3kPBTXeplm+PEgRw5Av1NbLi/kTk/vq8jJwgcejTtLY
	 OkpzhVY3B8Vz38Ui1vvXQ2zET6LKIfQQSSWFw7RnCpKOMb/5C9prb14Tt2zYxhChaQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798449741;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:Message-ID:Date:
	 MIME-Version:User-Agent:Reply-To:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=VUH3oB8Dk0G4qFISAm3QEAS04T7EGHPUU31bk9dl5zo=;
	b=QtcOkcTJPA/An1Gx7yOtDnQa8drET7pVsacfmEhDXwqT4udxBTN3krSyvLS7c+xfXkwp
	 mLkL9v71k5b+XDMHsJRZk/WLexhokmEWRwWETPGXGVRQfSfFRssL81UYrLyixvhHWfR/W
	 2ygZLhFn0maEe1S1OvHDDpWzNzp52865TnJV4J6dTlepIUDxbGKkipzYg36M4Ccl9M65u
	 LHJW9Gi24pz/NRzcy1WIcT/yjSgaKkGwSeZjojBPyw3nSNjX3QkW8JPwq9ryfVCX2ktBY
	 VRLTyfTD9g3Nt1jni0bMfoHcMlerWx8SguRm3/U/othJyMv8tcAKnLRm1C6b6HGXAag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=crWYgthT;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA0E6606A31F
	for <linux-btrfs@vger.kernel.org>; Mon, 28 Dec 2026 09:22:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA0E6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=crWYgthT
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6c9883dbd62so5653454a12.0
        for <linux-btrfs@vger.kernel.org>; Mon, 28 Dec 2026 01:22:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798449739; x=1799054539; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:sender:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VUH3oB8Dk0G4qFISAm3QEAS04T7EGHPUU31bk9dl5zo=;
        b=crWYgthT4mXonvhi4mAg7k0f5n/+qLXzxZrExPqoFz/4B6JJfMrpiDyUUKVRxb1a+Y
         IS5cWHAdDqei7auTnXyhQHk4zJvdnGAjYhm77cEs9N7kyVhemmemq7s4iJMLUEYkfoK3
         T2Pfor/mMC2P/Wto+RBUO/zBy2w1mCsg9WMEuu7pCeqLRjcY8Vm8opwer0dU7bSkI8kO
         Ijvy4+nlYJmb+OOvrxGKEpJ8Goa87gzbH3KetIHiSoeknm/u7AiYXHcWnYFOm0NT2mQw
         Snu0pPxMsEwKnoLuq4/Uf2uOBPtEOiI+2icIvm6AE2qxOYVUGzgxwWzzIgk70QpvfwuX
         lphQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798449739; x=1799054539;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:sender:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VUH3oB8Dk0G4qFISAm3QEAS04T7EGHPUU31bk9dl5zo=;
        b=k8Nu0/m5cZYVUwzsCu0KqwvMst08GpbpBLU6tBQURno2WsIx0FVFDe+swCXBGQyLu0
         5aoWEZw/oqL14dCqfhTxAsm+0/W5cj8byV5wu8knAOuSiMKJPXEFKULxty1lLRkF0k7W
         5hUdYu7kVDMEy6/bSLnQ6zbe4RVdS5Iv1QINKTSBFsy4ZC81+ptuxdxSKYIInLz2g0hN
         i2x5b9VPgCfLv9+AtgwRrnF9+fxmv/OSK79b/RxDEyMSy+dc2vkL3K7u0QXv8JAQ6hBa
         v013+4zpC0D69ibbHZxkfu8Elo0rh3TvRIuufo9Akmzk3p4X3Xbqqeh1ru8kkpD79jmj
         uP1A==
X-Gm-Message-State: AB4q+uE0DMai5K2OoP/mtxUugPZ7F2rSArC1f9Zh5VgrvS7mDMV9lqSW
	z3dRGyV5BFB6l8rW6d2HDdZ6neKroZAuX3Z7azaXQYK/Zeoq3MEXXnua
X-Gm-Gg: AZFdTZd2KkPw0sYojwJdrKn5D0znfOFAMXQYUMYnC44gOEa/Qedsg1v1dakg1j0DHjG
	7QoNIZM3AXyxa/pVTycDKbAU4jogsJ4A6KFUhRbmiEgHN9tliKWhiIrJrqHGVtAQSitoY6SWS5q
	zv5MogESN8VqJlQOCYzjFmlIQ4lPPJKeONC3tLD1IycFuIOQ5cL2Cd7E2YxMk9QdVun6VxKOUUB
	eFN8Ez4uGYD2Ez9P4XU28spL9iWpJbmxd01KUDoHcrCpX/avzFSTf6B70flQgXEjnwPnjLmtM27
	pFaksz7/K0kjLtNpzbcqSjZvrBR2p9pHZ9eOJqpbCM/l5JUzTzoNjp2w/8IsnKz7arrdOlzRei7
	Mwcf4hEp5XTT3vywL3SaiKnBMu/3oLwZxn+isVr+/v/exBxVWuDSy/NLMAGjJEyZ7NrhR+LRPWc
	RCSyMz12MPdssW02doMnlMXy0L61/8/zTmX5bdWmQCGzH34a5+1/WP6+beauajJ5R58ASqGvh6Z
	04amsDs3KEEbwIdEb3w8J+yfSKLfA9i4Gtr5J50TmofCi4I5Q8bnQDUUlul8JKj5esjuITqwW+i
	R+eBfmeQH+PN804EI2XNqzAMI4jE152+NhSJfhIWhgbSMnYM+iaSk6lNi482wy44EzaK1TWT2kD
	YYH1s005hEk9oE4Sd8rAJj1CmDyA=
X-Received: by 2002:a05:6402:2809:b0:6d0:2de5:21fb with SMTP id 4fb4d7f45d1cf-6d2fcc615ebmr9733840a12.1.1798449738697;
        Mon, 28 Dec 2026 01:22:18 -0800 (PST)
Received: from ?IPV6:2a01:799:3a1:9700:2f9a:daf5:7bc5:afc4? ([2a01:799:3a1:9700:2f9a:daf5:7bc5:afc4])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d38d442503sm5846511a12.17.2026.12.28.01.22.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 01:22:18 -0800 (PST)
Sender: Torstein Eide <torsteine@gmail.com>
Message-ID: <45fd627f-194c-4df6-8e57-179d32bf3b5e@gmail.com>
Date: Mon, 28 Dec 2026 10:22:16 +0100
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
Reply-To: torsteine+linux@gmail.com
Subject: Re: About future RAID56 + replace/scrub patches
To: Qu Wenruo <wqu@suse.com>
Cc: linux-btrfs@vger.kernel.org, Christoph Berliner <caberliner@gmail.com>
References: <140f5c92-fb47-42bd-a288-05a703d7d9ca@suse.com>
 <20261228090853.486607-1-caberliner@gmail.com>
Content-Language: en-US
From: Torstein Eide <torsteine+linux@gmail.com>
In-Reply-To: <20261228090853.486607-1-caberliner@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Den 28.12.2026 10:08, skrev Christoph Berliner:
> Hi Qu,
> 
> sorry, that was too much from me, especially over the holidays. I did not
> mean to trigger an immediate reply or review.
> 
> I will not post the RFC, and I will take a break from sending patches.
> Nothing of what I sent is urgent, so please just leave it until you want to
> look at it, or not at all.
> 
> Thanks for all your reviews. I have learned more than I expected.
> 
> I hope you still get some good days off with no btrfs in them.
> 
> Christoph

Hi Qu,

I agree with Christoph, and the same goes for my patches.
Please leave them, v4 too. I will not send more for now.

Thank you and the other maintainers, not only for the reviews, but for 
all the hard work you have put into btrfs over the years.
Much of it is work that few people see, and you probably do not get 
thanked often enough.
I rely on it, and I am grateful for it.

When you are back and rested, I would like to help move btrfs forward in
any capacity I can.

No need to reply.

Torstein
