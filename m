Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798229643;
	b=ZHgrlkRj1hR8hMIP4D1Dfckhnr/pvUdi6SQRJKM1LIZKo5SRG3bMtbKkJkF/6xEEN72Q
	 Uel2SKNdNrCkXwvNjoh5inLhp2LiXCtMKQoBTDxXQA0ZC6iRqXxOwqqMwB419b0eLf8b0
	 FS3dUW9LaTXHoOJVUKJo/L0OEpZPA3Yo1PS4jd//HCZkrE+IdoKNcWSMB52ANPfJP3LlF
	 Vmm34HZU/HSpDjtGatHEH1W1dioxAmwHDhd6AYE95Yj55aCuhPXqYIqFjXHP5/mMhamuG
	 JVTn5zKHQ4SpBM05VlfAijRvqso5crwQOPTty6+NxWMKI6OF75CxczZhQt3ldgU598g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798229643;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iTjHyuZIbwRj/0wVMIDhbyBxqHyH5qLnRJy893lUGqE=;
	b=5TKcyr2RjCEaQNSKAMzWHXmIepFapRpOGT6L2ECO/mbcmdZJA7hMtRGUC3fDczgFD33s
	 vkgkH7XAZqv4clo5EnPIDosEtSIy+F41p5OSYBzRk6ivZVi7zD61lHdbwEu5ETCWVDFpz
	 FRDIfY5JaKW1nH3PeTdriRzOjzPVcCxteiaSYgK111pQigHuXfMPtYo9AtHAVD4Uo6VZn
	 RIvEN0OCxow0PZfL16QMEouw60x0id4GQpTg7QOOJyatW1ZPrrNKlJiM8bjjpTpmmwguu
	 L7KBlRydS0DWHFty8b5e8J1j89Ecg81EDoVxe+RxC7AWFuCcqv/5BEFHChupj7BLYDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QQVhaoQL;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B2BE606A31A
	for <linux-btrfs@vger.kernel.org>; Fri, 25 Dec 2026 20:14:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B2BE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QQVhaoQL
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4efee1d20d1so1821473f8f.2
        for <linux-btrfs@vger.kernel.org>; Fri, 25 Dec 2026 12:14:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798229642; x=1798834442; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iTjHyuZIbwRj/0wVMIDhbyBxqHyH5qLnRJy893lUGqE=;
        b=QQVhaoQLYGFQ6cYbkxl8ER5dT1jIjC1o/4Bp2KeCaebXQU80igRd2LIZFW4ZnoK0KJ
         Cgpx1DZLaSUGTzKThIdvHsM4YI287Mc1mRq+AwOsVOjJZLECa31iSXXTFOlOo0MJqlBP
         kUY3BDgZeinMwqG23RNeUF4CSv/JSacDg/fvNG/y3RsGfDMVXEEEHTQBT0N0t82lERwn
         +fmMleC5y9UPa5wwssYNZdD8oRVp7OJYUy8KlCavXRg2sE/xrs6ICh253y31NTsvpmHY
         ATto7P0xl9P8kLX+34kaoAeYIdAHTDFavw2NtXM3w5sQC5r3V/LjYnV/obw3Kyuvday2
         Odow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798229642; x=1798834442;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iTjHyuZIbwRj/0wVMIDhbyBxqHyH5qLnRJy893lUGqE=;
        b=sqmbARmkR7t50bied7ThmZzmhvXVff24LXbH6qNNUVdR76ETyOwhwv5Eu6LgwkbesL
         wtto/Ppvq7vJZwinVPh55jz+vR4t2ReBGNalwmqA6vT9X4miPGM/3GRc2cUYwAhYNP2A
         siIf7b9JLVwOGGRQkMTSCYqW18mkBIHDPxKyn5dpS7ko7Y/yIrhWwjBaLF6Yn1EroTgw
         4JGQyYSmM+EJHwOwxYcVH/+aumfMNd5bnVuYMdAgw4TcZ+r76kWrWLC/bFdqDZHMT67D
         uV0UlSfscR3BePxClwI5MWMt8+3uySaDtoThDHnM1PqdChCt6CqvhrKrwb0S2vjJE5V5
         3hvQ==
X-Gm-Message-State: AB4q+uEEfXezheb4BYLo4RmlgCOXvjLRYeIWdZZP02c6PzOoz0eBsIzB
	806w1YgTC8+IIPKPbucBIwfgwFmxhOSlTjrgX1BjZB8vM5HvQBIz6WVelc+ZDw==
X-Gm-Gg: AZFdTZelu6uFmClT64iWRyhRc+rfHJo9DD4umndQdzGOKZz5EDBCwDd0SOfhDlhWyxu
	fPTVvHsgoOg6Y7vozF45+/DpMhKWDd2I7Ff5A9kyevkJtLNcaJumD8JfM0EPONj+8j8JFKZOrVg
	pfVEzK0AIK7dHwhgAQWEey6iPDKUFboDYFCuz90RD3rdrtMaknU4aS/0VPmElRuz2Z5MeOgerFS
	8FVdcKjccCcWPdRREU5fpPe6gLI5ilS2MgHRMrHjmJVQah2CtybUeAeoLclyY/y2wIS00RkXq5r
	GWGLutw81QMJZ77SfxrNbRwDfDEiqJT7s53DWTrx6LEO0nx3jp0szSbyxkjD5iQUPXiOGozKIZD
	Jy30f9c1bsNznLLT/iEEdwISUPd/4trw50B1mM4X5JS1iMfwzCasxuh+tZt0tIIyFLopN1XfrgV
	SrNaZSAjzx/wPwDhV8By6DAlIbdYeZaI5y0Ux7A+nWNMPpdy7g+Z9mKY1S28a1LqnFpG+5AvwKg
	v5oQk7vhsYo+6KZBXrZrO5xeDT60FKxtBACkpLqIzIsgKIYw8FTyPSKwJKtHufue+1aIZLscx5T
	CMhjXQfOQHtiCFfbBzWhn4wP9LM3EoLssbtCzmRNQMdzcVvbnXDmFWCJCIobiFKWP7wDMuTCmbj
	4spFNTE70qvCnLmwkczpOdqDgGj6XW/UTaFbpvo7k0Q==
X-Received: by 2002:a05:6000:1a85:b0:4f1:496d:795b with SMTP id ffacd0b85a97d-4f1496d7ab7mr12300798f8f.20.1798229641687;
        Fri, 25 Dec 2026 12:14:01 -0800 (PST)
Received: from Arbeitszimmer ([2001:9e8:db27:1200:9ca3:21a8:6f8d:2bec])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13ea1423fsm19406101f8f.0.2026.12.25.12.14.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 12:14:01 -0800 (PST)
From: Christoph Berliner <caberliner@gmail.com>
To: Qu Wenruo <wqu@suse.com>
Cc: linux-btrfs@vger.kernel.org
Subject: Re: [PATCH 1/3] btrfs: scrub: do not overwrite good sectors without a checksum
Date: Fri, 25 Dec 2026 21:14:00 +0100
Message-ID: <20261225201400.174345-1-caberliner@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <3bd133b7-72f1-4b0e-930e-3b96718614d7@gmx.com>
References: <3bd133b7-72f1-4b0e-930e-3b96718614d7@gmx.com>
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

On Sat, 26 Dec 2026, Qu Wenruo wrote:
> If you're using nodatasum, there is already no way to distinguish which
> copy is good.
>
> You assume the data on that mirror is stale, but it's also possible that
> the original mirror has bad data.
>
> There is no good way to "fix" this.
>
> Thus I don't think we want to put to much effort on NODATASUM cases.

Right, there is no way to tell which copy is good. That is why the patch only
leaves sectors alone which can be read without an error, as scrub did for
non-RAID56 before the rework. Only the unreadable sectors are taken from
another mirror. If the original mirror is the bad one, its sectors just stay
as they are.

For RAID56 there is no second copy. If P is stale, for example after a power
loss, the good sectors around a bad one are overwritten by a wrong rebuild and
lost.

If you still think it is not worth the code for NODATASUM, I will drop it in
v2.

Thanks,
Christoph
