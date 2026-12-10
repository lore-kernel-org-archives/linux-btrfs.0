Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796929444;
	b=oxcu7GE6JEGyV7B04YtefSW8+X7vAXi0kxqsyAfo/lD8j0xCE9nHKbyxjAhSSg59xC77
	 V5JrfcP59UwI+6osYF/umLKUZX/Nf8jvXzq2uYu8MwFDxMyKBOeTfavVbUPuzy+6VGTSg
	 hxqKfSxLpR34ULl/5yOEn+8T8ADvbL28jVpTghju0zr4MsBHyrUZvwN7FI6tsoPquu6OB
	 E4kxvPvPkvh1prJAvoB4/wuS/Nqd+VTWfQf6S1m79Kneg7RqFGTyE6Gxh3RR5HundAM1k
	 umKe11EhpOiFEa939QSIwM5ewuAMSwgznqs32e0qm6wzslcPfrQ3YnrJqqebYiqQAAg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796929444;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9EYZbpt0Zk8Dd6z68m306ut1u+dx13hHTNfMpbnlQ1Q=;
	b=GGxe4FdoO1Tt26jSUo2nNJ4CTh8493c3xbrufCL0jAc8cEVi59P9qKmeAjg3rxwULkjp
	 dRcr5+LlZU2hELgJIbRUgugyLEhT1c0n3hr5EzPIav6BtUYitBILfbn04DvnDInHcvcxl
	 VwdPKcAjsGOIFDWdEkNvpHz8PmxyIUi7Un39d/9Qv8hmzygCu7MmZhMQTCmVwUWrIRWd1
	 gzuXMnpI1PS5U4xVlx01hZ2h/4NJzrklmSmTnZaVCrFYza1sOffHX2F9B8mTg5m6qbwjt
	 uDQ5JGKjUg3762S4xcZsjd58ev+VNYxW2wKXClu26TkHX11s8+Ate1eAtZft9kT8smg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=markrose.ca;
	spf=pass smtp.mailfrom=markrose.ca;
	dkim=pass header.d=markrose.ca header.i=@markrose.ca header.a=rsa-sha256 header.s=google header.b=dsU8m4Dp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.176
Received: from mail-lj1-f176.google.com (mail-lj1-f176.google.com [209.85.208.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A276606A335
	for <linux-btrfs@vger.kernel.org>; Thu, 10 Dec 2026 19:04:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A276606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=markrose.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=markrose.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=markrose.ca header.i=@markrose.ca header.a=rsa-sha256 header.s=google header.b=dsU8m4Dp
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3b22635df33so1386281fa.1
        for <linux-btrfs@vger.kernel.org>; Thu, 10 Dec 2026 11:04:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796929442; cv=none;
        d=google.com; s=arc-20260327;
        b=Qs8K16WRKOY2/ScJv8YTi3BC2KZyoRyW5WI11yWJT0okX1QFzJXRhvhStA9VX6dCOh
         N9SP8m0maElOwti0hCZ3ztCe8jqm1useI1Ud2jHGR9PR/6ina+7hZeu9Oczv04u9LOaA
         vWRqb2B8iDXmI35TMBeojmUFDzaxCDK/F5litsxsw2IiuuohXFlw+M3FzP06yPw7r4N7
         X208XGsBn5kGIcNo3qQBQkqkor5mGxNv5FHImoDAbg7MLO0kATHIGCYKZjl0x/HDF9D6
         W0IgrlF9a7kHTBwFRiPygsKxymbZYbADJ0qghpUEuFBV+06VeEOYwti009d9MhYGQbie
         Zm3g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9EYZbpt0Zk8Dd6z68m306ut1u+dx13hHTNfMpbnlQ1Q=;
        fh=S2DzgOXuWSAWwYWnz5yhgzCB+GjTTDwZYNy3JDE2D9g=;
        b=kBuQ4qq1RPeVngjug4tuanlm1vrlLEiQFnolf5BhxNYOG8jLukLFT2dCjGI4XMxSK2
         WcNoysCOvgA5WtvoQCWgF+GajjOJn7GpkBNVTGTTZRvLTYRgRmN5PAPJ43j9F8UWtu4V
         grvDVxlTWm7WrU4/z8h5NHfPFEkS9kLhzriy/IbyvG0ERR/BturZ/p5fvIxwlQYwHuNI
         gL+ozLmUuXxjmL0Db4qBpcGFMAik8wrT5P8qphCAtkxkS58lucXRYn5TnabTa+77S7Bx
         Dn+CiUxocn+wtbqY3pL27WrS7zNIGh0i6eXNJMKCCp0te2OFfBmxIzddF4uMv0a0CoF6
         E5Zw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=markrose.ca; s=google; t=1796929442; x=1797534242; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9EYZbpt0Zk8Dd6z68m306ut1u+dx13hHTNfMpbnlQ1Q=;
        b=dsU8m4DpaBqCjOZTHJKBVlgXrU3TrQfFsrU2BrHFCiWYfLVaWS+5XAzUPwuSKI2C50
         RUP0YTM64WPWPUtCIzMwSNS2yT+8adkrCoeDIhWXk+kdA7eDq8b4mQdM7HUDssL+ee8E
         vh2ImPwYigItuuPBVF8KG8h0qeDf+ZQUNfryA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796929442; x=1797534242;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9EYZbpt0Zk8Dd6z68m306ut1u+dx13hHTNfMpbnlQ1Q=;
        b=yFf+mMOkrsnqkGhkdZBRWUSJ+Y2YU9nGaoVKZ7NUL6ORcwAxYLrmXBQQ28CfCtYNj2
         5KnXEaoBvtXWfwdRICJrhP3cMTYIF5e5uQvuH+J8va2B46Ht9WzKIAr7Isjc6C1X5/UN
         D/IGbr2GZjO/p9jsP1Z4/ycjzVbXcptILwAUnn/p1k66P/CrO6xFVRvtPl4yqSYBMEf4
         bp3QwQaqBXgPyCyeA+Obe9OPP3X0uymNm4ou2atPtf1lfgVTnW2WBUP800fakRvUAyI+
         IVUqrRuE9LMOmeTfMF35iT3eQ8mylprjcFEnEQnOgmkl8OqJSUu1Slw4Mchj+brT3OP3
         Nm4g==
X-Forwarded-Encrypted: i=1; AL+hErGuWEu0X/MykhfuvKWwDh0AXXlLMUZ2USM9CFBRrz1BLv8TUymqTpFbiWccjAJMwl4RVnBZq6VdCth19Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uFVxLQd7jMHYN7AD8ELa7Jyjy4ygvcRQ3xKuIh74b8crvjmiF08
	etxhIA/CCp6bj3EbFpgPvpDZJkgWV/vlby3UHOONmGFx6tzwr/pjh5sCPYyNMYL7bTVL1o+h2kq
	N6E5KWhpCcAr+lCW8Gs4OvtVLKLIRP3aNqmJagAJlOw==
X-Gm-Gg: AZFdTZdo1PWq2il8MDSgduTQ3iAxXYIwWlRUcc5MdCpPNqynwjnIWvtkp43QU0xFeFy
	y7A5CsSrFu5jZ2A9xgqoJrkZnu2kJKt8oF/lB02QzQ8pRUSIvrouDu6sRV+yBZgm/QIjqP4bmDY
	KtfoG868RmKEZL51UoPn95PF8iFQMxqkPPYkvnSouuEeJ7ZUaqpxOwRt6ZXCHS5TdKoH9iMXIhq
	muIchqUIDeUXoRzfqgTxfYuO9OMH7Mse8woQlHninWy37v6RgwhIMEfDZrNk61V8gIJHWFykLDq
	8CAULru78sMJwViQxFItpqVcNbeJ511z2CYoEBnOZvN/iG/cCjsYod34ajjflNQwAzkIVuEvsfx
	cvj0DWUCwKvW0NNz0IWVI0kmmZnNDd/s25EHNMFDEq358s+Lq2n00Hg7M
X-Received: by 2002:a05:6512:12c7:b0:5c1:ace3:1297 with SMTP id
 2adb3069b0e04-5c50559bdb9mr29285e87.30.1796929442332; Thu, 10 Dec 2026
 11:04:02 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210044539.111503-1-markrose@markrose.ca> <87jylhxb8c.fsf@bur.io>
In-Reply-To: <87jylhxb8c.fsf@bur.io>
From: Mark Rose <markrose@markrose.ca>
Date: Thu, 10 Dec 2026 13:03:51 -0600
X-Gm-Features: Aa3M54rT6FyQiPd8KpV18Efa_DuDQXp-v1FOSDL2LxpVRnYMJV_kFISEfmF4ovU
Message-ID: <CACiSN6U4CNiiT9XgqSj5qKfB_EDA5pXe3ynqOm=FD04g9K2yQw@mail.gmail.com>
Subject: Re: [PATCH] btrfs: fix divide by zero in the round-robin read policy
To: Boris Burkov <boris@bur.io>
Cc: dsterba@suse.com, linux-btrfs@vger.kernel.org, mason@kernel.org, 
	asj@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 12:04=E2=80=AFPM Boris Burkov <boris@bur.io> wrote:
> Thanks for the fix!
>
> Rather than checking against U32_MAX, then rounding up to a sector and
> checking again, you could just check the rounded value directly.

And thanks for the review! This is my first kernel submission after using L=
inux
for nearly 28 years.

Checking only the rounded value misses one case: value is an s64 from
memparse() and can be up to S64_MAX, and round_up() overflows near the
top. "round-robin:9223372036854775807" rounds to S64_MIN, which passes
"value > U32_MAX" and is stored as 0.

A single check before rounding can cover both, since anything at or below
it rounds up to at most U32_MAX:

        if (value > round_down(U32_MAX, sectorsize))
                return -EINVAL;

I'll send a v2 in a moment.

(As with the patch, this analysis was done with an AI assistance, Claude.)
