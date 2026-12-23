Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798012332;
	b=pQhAgYbxTCvdB1DGvCdgqKuNWON3P5SLwiUQsEk0dRjCxjrREBidHvhq6BMTK0LYTani
	 nVC7cWtDgw80xjLcAOkMjfsIsbMDiQih/kIvx5I2Sr3G2ZXiyHIXEKWqi1WM/tQOinyg+
	 0mgvbpof2CQT/jUw0jnfdnHEqUKpZm9Wou94nIUNLzn/ePXbzDFg8datteQzzzgTm0YNI
	 Vza3j7LkZyCSPSQenIF/fLkeqKej1k0k64RDj+jihTDIFmZYOhCGX2/liptbqfiThSDDU
	 6pgsfpMNKEmRgyQ4uZrj4l1bgj+sAcXHwDTQr1utFm8a3cT8inshGt/9Sd21Uh366Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798012332;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ZGt6+inMmrSgRRQlcG+SJejoFYoNGxMx741TrbvqcbI=;
	b=dL2YSZD1wwfSHHFUmlbpC9ZMQFnt21eYrotg1BS1bppD8SgYp7Ew2ndmP9xsO/7hWw1X
	 zSv8o/IpDy38994HSLDUL7G1mbrKgOpt19O/UjF+BbSAPQQdds9x0IkdHsGosh6N7OYDg
	 GyEhXhwq1rqSi8V4Qj9XWRIgPzQFgWYRPbnq2yUNc8cXunF0shkWIy2x8/W8Z8UHm/Nbn
	 cHvVFuYeeC6PrRXeykgkU3AV4A6syjA0BGknc+qNVCMXjUPWVpJK9yCM67raOrYsTZbZ/
	 n+18NUFt52JC0FFIB58eKUY84SDgzea4WqjiO1QHine20xgsWm/gL0B7PTPaKYgrDkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="wl0yx+P/";
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9F5E606A33D
	for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 07:52:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9F5E606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wl0yx+P/
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c5990c7b0cdso236837266b.3
        for <linux-btrfs@vger.kernel.org>; Tue, 22 Dec 2026 23:52:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798012330; x=1798617130; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZGt6+inMmrSgRRQlcG+SJejoFYoNGxMx741TrbvqcbI=;
        b=wl0yx+P/V72cAUOHHeyCeqVd8w6ehAN7oXaVwO+bUXhQnQ5q0CbK68ZqDmNcKuy51p
         GhiMfkEIEdvRkYSkAeuWnAnGuO6Js8OXRYX84gD0zaOsiiiRX+6I9xR38Uqs3S0yRu81
         By1YRWvn8EhKjBOBx3Et2g7YwAsAlPxJadUPA0WPSmdaLdFGZjhKE55qfz/6tLo/8wZ0
         +4L+alM2vcZ68YQ7t29/dRQ84nP9pQAoAmlrWMN1JajDokWwBM8eySz3+1jz+9e1y/p1
         PhIBNuJYky82VTGHaQp47Yp0DoDwlHw+3ienmm6O0AvVfyqvLsUeqmdMV3QGZCfhVAG1
         E8hQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798012330; x=1798617130;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZGt6+inMmrSgRRQlcG+SJejoFYoNGxMx741TrbvqcbI=;
        b=dmGv6d+ZiWUXkHuVEcIgM//hkhO2CZC0/n87prnX2odJIQR6XOS1eOenpMDrHmCSv3
         OrtQ3GJl+k49ZAdzyXLap1v1hQFZwmUYs/H/dhwymY8xFDkFoS+u/lppjJxPbdwpIhuE
         gqv5SvltRp8N4RIpaacX9Xmo3XWIV359W7B0L4F4pujwNROcMB0yhuXjKlF0rso4r4+U
         5QRlZa+p67X/lXskqXxkykQG9GVVCdsmBJmQKVTgc+zpzFSd+ABvyoYEeGwu42hyb5UT
         0WbnfoY6tAjpO8r2ScqjM6kmI0JZge33TAwYXQqmdd//w23LRt0+WjKP86Up5e0MaJJ+
         mMUA==
X-Forwarded-Encrypted: i=1; AL+hErGoOyFdeTbgOtTcELZjYTLS0xiqxZcgyZWfF3r2f5X5vRNgOQnQoKRGcR2z6KgShtMGRU6Om40wTek4Bg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGO7D9BppYsyoVVEoaVz3S2SbfWIL48GN3WRYh9hWivX6egs8yD
	pR+3DWh+IvtZPd1GmcvAJm82fYnO5cvgXEZrsIa/EAkIedA0FS22auXg
X-Gm-Gg: AZFdTZc5INWg43WsZWfcbfilzQxm7NFi4rnIEUEDNM7aSjLzuSb4IUbb87HN3tb8dHl
	GJXtHRIZQAURbTp2UsSoSljS1PbYZ8USgJ4eUOhCAW5uXuKQlGat3tzLL6sly29ocUi1RovKT6z
	BH35va70geFgbikk0viXCv8MS7GDMijfjDaijcPRcoBWMLO6CNWFzQKNi8c3g1YDYpA99eDYoRS
	2RzB/+op05ulgM5WhkOE6fmGHp0QThivc/Ykp9eFI0lYl27hACpSH0u2R+aaGHyMSMmfdhfPJun
	XMEQDSv8cNXwFu3I2e4xAjYgbkAo8s58tt8eWzAuCVPClCmcux+gARuPqLvP/aFX1hK3p/VAIT1
	0MVwaLXbjSfhPXsfyWQ/Mk7FfZGuxymrmOkqcRmKgfVlMLLiRulWQPRQ18hWi63Bco/yOfCrbFC
	ak62lQh9Lep7GKN6ncjVwBzttbJPzUmls1iTHV2XBRp/ed2Q7TfXo2c+pXTiPfcaW0QHCBn7vO0
	0NlZclAoxNi4Gs5FPRAfoCXvg0EQuwc8qwGf0/xvKN6JIRlQcz+6oKytHyqb2qJjO4/OwIkq6rq
	qg3fyOZDiBK8ejeL8U2s9B2bpNlbxy4NNN0gEjD7YQEg2C5qzK31EQCvm0Fm625rr52VTgekYzA
	TCHoj5xLty+AnVumQ2IMZrc7TXw==
X-Received: by 2002:a17:907:7295:b0:c57:8e5f:9e4a with SMTP id a640c23a62f3a-c59ea827793mr314142266b.28.1798012330211;
        Tue, 22 Dec 2026 23:52:10 -0800 (PST)
Received: from [10.6.0.3] (17.51-174-230.customer.lyse.net. [51.174.230.17])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f332asm311334166b.40.2026.12.22.23.52.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 23:52:08 -0800 (PST)
Message-ID: <cac62681-ebf9-437b-b787-3d5a6fd3aec9@gmail.com>
Date: Wed, 23 Dec 2026 08:52:04 +0100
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
Subject: Re: [PATCH] btrfs: scrub: copy free sectors of raid56 data stripes on
 dev-replace
To: Christoph Berliner <caberliner@gmail.com>,
 Torstein Eide <torsteine+linux@gmail.com>
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>,
 Qu Wenruo <wqu@suse.com>, linux-btrfs@vger.kernel.org
References: <20261221-btrfs-raid56-replace-parity-v1-1-9563bb1bf000@gmail.com>
 <20261222053707.23227-1-caberliner@gmail.com>
Content-Language: en-US
From: torstein <torsteine@gmail.com>
In-Reply-To: <20261222053707.23227-1-caberliner@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


Den 22.12.2026 06:37, skrev Christoph Berliner:
> Hi Torstein,
>
> thank you, your patch fixes what I reported. I am not a kernel
> developer, so I can only offer test results (VM, loop devices,
> for-next fbedd949320, last hunk ported by hand).
>
> My sparse replace test (raid5 on 3 devices, raid6 on 4, with and
> without nodatasum, with and without a missing source) shows 0 of 128
> replaces with loss, against 16 of 128 unpatched.
>
> One observation on a corner case: on raid5, files written during
> a running replace into previously freed space can later read back
> with EIO (or wrong content with nodatasum) when one device is
> missing. I saw that in 4 of 4 runs (2 of them with nodatasum), same
> as unpatched. A small RMW write there sends only its new sectors to
> the new device, while parity is computed from the old device's
> content of the other sectors.
>
> In case it is useful, I attached a small add-on on top of your patch
> that writes all of these sectors to the new device during a replace,
> plus two smaller changes described in its commit message. With it the
> same test shows 0 of 4. It was written with an AI assistant (Claude)
> while testing and has only been tested in a VM so far. Please use,
> change or ignore it as you like.
>
> All results and some of the test scripts are here:
> https://github.com/Styx85/btrfs-raid5-raid1c3
> I have also started tests outside a VM, on three old PATA drives, but
> not with your patch yet.
>
> Christoph

Thank you for the tests and the patch. I can reproduce this. Raid6 has 
the same problem.

Your patch also commits the transaction before a block group is copied.
Sashiko reports the same race as critical. I have not reproduced that
race yet.

I include your patch in v2, with you as the author.

I will split it into one patch for the RMW write and one for the commit, 
before mine.

