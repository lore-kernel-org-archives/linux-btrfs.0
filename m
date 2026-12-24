Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798098161;
	b=22CnIyvAh9OD5+13kCTgNdhy0+n4UWgOuPA34V0twyRNbci2hW32l5UBW8BnqkrzJmDJ
	 jb7sZOFJ3kG1GTTpWxWQGml1v8w6EjUN7gisoK9Qk4rlc1U+yp3SCVEo08AqaQTc1gLQN
	 y1I6mAczYewBrTJaA8D4GAx6tVdgtCVC3TO3Lq2G6avb2iT6g1lwbV7Rl7YauOII+a9Kb
	 zGbXymNzGpjPEUmsqpBUaLUktz9gHoI7YwhewytSpDPcjf9/hwq2F/LYXuLbgxtyXPKJr
	 6FxIkxwS6OMnij5PIzPrgv2vlgq0glsJ/nIK7xne6oGZCfxC5trijtwhS5QykIWU+mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798098161;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=XCHEwpoG89bQCQDHCQmw5OaMFBNrIUzSjldAOa97bMk=;
	b=AHQdqfNDGVWaCDkJ52uMp2N7YuEoxwQVPVBbtY0Mvt/of+O9AIivujf7Kgz5QhIZEFVH
	 GBIkw7TI7v5HOOKL3DbQW4fxMtc/FblxoFcnMFkOISH17qctspZ2A2v9R29S8XQtiUZV7
	 aSP94ri+5cUui+4yA8Abt63flWu9aye97+d8da5WOax6Qb/rn3pXvNd+ABXJa2ySOFhti
	 iCfotw0cnBdGxB8xkBGuI5Zkhhw0rE1Sy4WQPc1Xl668miaNIfn/4dIP8DNaDRCj6I4rH
	 q/uTuaQOBOyBA+q4KTonUadVuyTRw8tOkjoWHqHOSSmZUMomX7zGUimCJ/1p5VM9VTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b="HFC6G/Nn";
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66360606A324
	for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 07:42:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66360606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=HFC6G/Nn
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bdc09f8e68so24157855e9.1
        for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 23:42:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798098160; x=1798702960; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XCHEwpoG89bQCQDHCQmw5OaMFBNrIUzSjldAOa97bMk=;
        b=HFC6G/Nnw/WvvfwZkucZmERi1dJjTRO40eJWzeUb8NwwrSkwbtxBAab1pQROXrw5yf
         5wngnmGklxtXpOz0wzYtFUr42ZvGMfMGGsAlvuOUhwp3n8K9VrL/mn+WabVU2rxUMIta
         U7KExg3fbFNY2a97ixTxC6z3TlzWwFFR5KLzg/PllwckrvRyqwu464L7mGSU3dN3z4D8
         Wa3ttnESyjTBZHlkDH6ox+O4vaxWqcRwfpioM/6jy/EV2zueSKlx0VYXKhMh7pnTySy8
         IKbxH55QBCpLxvmSxQWU199i5y9+etJVEOdRLUZ0TZy5lxR3FGPOxIAnpSjk0DISYGGd
         tniQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798098160; x=1798702960;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XCHEwpoG89bQCQDHCQmw5OaMFBNrIUzSjldAOa97bMk=;
        b=Q7GxY/4ocfrGSr1XqzpkYkW/0b3hXExudXlCCB/7FLDvbI7/2n4bXtdoBECfIevI3w
         dW14x4YEQiPmeSrk0ZvMXOArkGMoKxeFZOxZIYv92PMwXBXKDKlb9O3A2lWo/7pANEMy
         CpkBXcSYvQlCbLEdbCPCIj/53wkO04OU4BTeAmLj9i0o15j3cxS6LQ5maPPwGDcz1fYj
         oOeAbAiESxF/ybEjnN6KmOmVMpFLgchBSMnV8h9lWrYojPHly6E3vzxoIx9O7jtpAT9F
         P2d9DYlUyiQDGAsWKQwtXU4SAUJrqDljlU292rEJ30lRoZ26nIxZHWgRYpCuXyVj7Nhl
         zBuw==
X-Forwarded-Encrypted: i=1; AL+hErHU1aUSrVSB/mOKU3t4wowxGn6F4USBAqLHq6mDbf2JAFls2HP78PK/p2oiJ2WzvkKoo/OroRsZJOLfZw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFQKVKGbLqOL6XS1bugCcj1lZSIwEvR7pwgWkuotzfywAXagSnb
	2PqKgrriMg4BMA8tM77tOuRIBtyKl/kwkro6OTylFr47zPKXpjf39/gm39AO1MlfHxE=
X-Gm-Gg: AZFdTZev0nRC4WJiCB+6nulZsOiaGbBMYSAXBGoLld6ZXToeFeozU3cyIuNa9BRGDUW
	d1gEDQbWTjhTOwrmpgIJSPG5Ywkf+M46jMY3tSQaNw0R6twi6MSf2V56AqeVNAZQhXZe5C1mnfJ
	4nsHeZgTvsk4D5jzetWzg09DKNhNdc/DtM6BSZGeAmeTrqS4VH09AeoAdky6KIFYDlRCSNB4CDb
	p8GBtb4jBDbrrhRY1MVHrwAk9gQDY/2d3j+y6XuSgLJDAdf89DL3WsYpO7FsXWU8fCKEoOtvmSM
	pw+otQkugDwfjzTAsxTq9ZhQWUP++q57uODaNG3fyR1zed88ynn6mQHlKZkHy7PfsnXUuy2R+pK
	iW/xKx5QbhuIRbxnNwubhKNeV+gVCDDZlfriynxYUjtoO6BgqdL2T0RX7D/t32YvQVFaX/Nhxgq
	xzHOw+a2hezRRaTvC2eUjb4g1ZWOlEdZpEmxm1aCjpzbe6C92QyPccrfl0izgBwaGHJraIcj13/
	8KyOFJD82aX7twywVtpia0W3xzXw+vLtQqeY+a6JHlicmJ9m6G4eIcDKiESENDIIvzT5XbBzjEA
	eLephcjF1SEm9CJ33HgOmnojXTjce7DMhSNcgw6SyfXnHd0MiOFqJDggsrkF5mjp
X-Received: by 2002:a05:600c:5704:b0:4bd:8348:62b1 with SMTP id 5b1f17b1804b1-4bdcf8aa300mr102570145e9.13.1798098159717;
        Wed, 23 Dec 2026 23:42:39 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d075e9350sm13959213eec.23.2026.12.23.23.42.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 23:42:38 -0800 (PST)
Message-ID: <f70dc0af-6616-4c13-b1f0-223fefb4d20a@suse.com>
Date: Thu, 24 Dec 2026 18:12:33 +1030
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
Subject: Re: [PATCH 1/2] fs: btrfs: fix memory leak in btrfs_lookup_path()
To: Daisuke Mizobuchi <mizo@atmark-techno.com>,
 u-boot@lists.u-boot-project.org
Cc: kabel@kernel.org, trini@konsulko.com, linux-btrfs@vger.kernel.org
References: <20261224064209.321099-1-mizo@atmark-techno.com>
 <20261224064209.321099-2-mizo@atmark-techno.com>
Content-Language: en-US
From: Qu Wenruo <wqu@suse.com>
Autocrypt: addr=wqu@suse.com; keydata=
 xsBNBFnVga8BCACyhFP3ExcTIuB73jDIBA/vSoYcTyysFQzPvez64TUSCv1SgXEByR7fju3o
 8RfaWuHCnkkea5luuTZMqfgTXrun2dqNVYDNOV6RIVrc4YuG20yhC1epnV55fJCThqij0MRL
 1NxPKXIlEdHvN0Kov3CtWA+R1iNN0RCeVun7rmOrrjBK573aWC5sgP7YsBOLK79H3tmUtz6b
 9Imuj0ZyEsa76Xg9PX9Hn2myKj1hfWGS+5og9Va4hrwQC8ipjXik6NKR5GDV+hOZkktU81G5
 gkQtGB9jOAYRs86QG/b7PtIlbd3+pppT0gaS+wvwMs8cuNG+Pu6KO1oC4jgdseFLu7NpABEB
 AAHNGFF1IFdlbnJ1byA8d3F1QHN1c2UuY29tPsLAlAQTAQgAPgIbAwULCQgHAgYVCAkKCwIE
 FgIDAQIeAQIXgBYhBC3fcuWlpVuonapC4cI9kfOhJf6oBQJq3ujyBQkUpLw5AAoJEMI9kfOh
 Jf6o8OIH/0mqW+TQM4m2x3hCsnK+oB4yJH1qnGvIhFF/Lhs48wI02sGh6/4aA0hkCDfd9LHQ
 +ci4FUepZ9y4VS01+oIExbg/8ytzGYTzLtb44jK2GBOBVSJkMiha6jp22XFt7WUkT/tvbreu
 WWdGsaJIRQaZChy7xsMI8lqQ2WdmluZJ4LT0wD3l/l6QU1ZseMGySebdY9sVOQEOJNV7Qj92
 /KOAFNmeZshV/qDI8Iw1RTs6TvLqCcqmlZLCmJkYSVhT1RonWRren8xIRcFEgMe004IDnt7V
 qdQhk/nhTS9x9MBAhMRl0TTE1VKDLvVALsud3iZLrmmtYvwPApzGJk052f0m28vOwE0EWdWB
 rwEIAKpT62HgSzL9zwGe+WIUCMB+nOEjXAfvoUPUwk+YCEDcOdfkkM5FyBoJs8TCEuPXGXBO
 Cl5P5B8OYYnkHkGWutAVlUTV8KESOIm/KJIA7jJA+Ss9VhMjtePfgWexw+P8itFRSRrrwyUf
 E+0WcAevblUi45LjWWZgpg3A80tHP0iToOZ5MbdYk7YFBE29cDSleskfV80ZKxFv6koQocq0
 vXzTfHvXNDELAuH7Ms/WJcdUzmPyBf3Oq6mKBBH8J6XZc9LjjNZwNbyvsHSrV5bgmu/THX2n
 g/3be+iqf6OggCiy3I1NSMJ5KtR0q2H2Nx2Vqb1fYPOID8McMV9Ll6rh8S8AEQEAAcLAfAQY
 AQgAJgIbDBYhBC3fcuWlpVuonapC4cI9kfOhJf6oBQJq3ukKBQkUzDspAAoJEMI9kfOhJf6o
 SNsH/1ysUWOKmzY0rGS3ZdS61QgqMGhSWD/EJ4UiPw+xO4l4+GtX0fOAqxqsmBKqje3vyhBa
 Z5o/1Y+gNiN+E6RBcSz4b1TAd78sQ2bvT5DWOvBjeeVxHdiuQMIn4S8xk5ZpySBw5ifjoiuL
 0M33UVtJOzM8yfAeL+d/Rp4leJw72SutjkLyZTG/gJIp4pJGD/kFHn24OLL0IxEcO0gOekNZ
 os5e1R6jAJ2ILk7+MDnvU8wXHcCiVzuDhJLI1tih1uUIE50muHQJWbYuVBbdJeu8WlIDDssx
 UOCxLylNG3gDXV5MhLubPTOpp9OiFc/XC37nvkgEcrlmlOFBv4/NJCbECpo=
In-Reply-To: <20261224064209.321099-2-mizo@atmark-techno.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/24 17:12, Daisuke Mizobuchi 写道:
> Repeatedly loading a file through a symlink can exhaust the heap and
> cause subsequent reads to fail. btrfs_lookup_path() allocates a sector
> for the symlink target but only frees it if btrfs_readlink() fails.
> 
> Free the target buffer as soon as the recursive lookup returns, whether
> it succeeds or fails.
> 
> Fixes: c921aa20c368 ("fs: btrfs: Implement btrfs_lookup_path()")
> Signed-off-by: Daisuke Mizobuchi <mizo@atmark-techno.com>

Reviewed-by: Qu Wenruo <wqu@suse.com>

Thanks,
Qu

> ---
>   fs/btrfs/inode.c | 1 +
>   1 file changed, 1 insertion(+)
> 
> diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
> index 53f1059e1ef..ff766e5c9a5 100644
> --- a/fs/btrfs/inode.c
> +++ b/fs/btrfs/inode.c
> @@ -322,6 +322,7 @@ int btrfs_lookup_path(struct btrfs_root *root, u64 ino, const char *filename,
>   			ret = btrfs_lookup_path(root, ino, target, &next_root,
>   						&next_ino, &next_type,
>   						symlink_limit);
> +			free(target);
>   			if (ret < 0)
>   				return ret;
>   			root = next_root;

