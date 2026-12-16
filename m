Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797387180;
	b=Gi6PxfwL5wSb815ESJH6/Ee/7mFGoc6Tx8OY5BEMd00zpknQ0dAwvOwC2cGBVvSSzkrp
	 udu5+LqhGjG3iay9/1rGIyRdjWjVTaShv8ON/Y/Ac24L2unnXBWhFJnv095KqsrZsQI0J
	 OuP87r3jBhRkf0BD5yEaff3F6RalKW4PyvAbr5CO5o6CidrKI27WYdhg5/QW3ZvXTrsK2
	 sGj+Gy8Q23UcCIf9syhfVNzh44niCh+Nue6nq8asiMbL8fJqLkz2w3onulI7n5UfLulvz
	 TOmLETEn/E3tctxJ5K2c7jsgZK6DLzMzcYXs6fo20+Dy0PpDuP6tug2Uc586Kbak3Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797387180;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=+uZHkuynjQ2A0LwROqeKeMO/5Lu36C/c6qwF0OSyM9Q=;
	b=hqq/2X7mekujncYBH/CW4gOkr04Iz/aYZof0vR/GowsHb+pS9TU5b2MseVNj1ppxxNUN
	 RHh1L5eIB83VeXPqrSkAzcpHlCUmkp7B5tMYaFYcGIjLW2MuFrOqZYmWZ2jwEsduE9Uuc
	 yx44wTZlFV0mAtnxsgDDad67MKHqU4tFy3Dg06Z0yxekhdWyqgPX86yz+7sEonuTWcilB
	 nYBWNfHIf954qjddz+6e2ufSj8rpnNOrdhAIPmlGIjAd+a/FXPKfViJVX/zTk88xCDbDc
	 wvAHM1KW0Ahq3ILYf4is1iZNKGaSelIfJCcAivVwfSDc7rUZ1Ab7Ie2vW2S5I9Ay5dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=JUaJEa6O;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54CA0606A31D
	for <linux-btrfs@vger.kernel.org>; Wed, 16 Dec 2026 02:13:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54CA0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=JUaJEa6O
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc1bb3e785so7220385e9.1
        for <linux-btrfs@vger.kernel.org>; Tue, 15 Dec 2026 18:13:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797387179; x=1797991979; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+uZHkuynjQ2A0LwROqeKeMO/5Lu36C/c6qwF0OSyM9Q=;
        b=JUaJEa6OIV1JSsXQgMqaHuzYIVtpx0Mh5knHgsTjQeUFM1RfYekIVRBPKrIeGCXlBr
         6FNoVbVGZyU7ZshiqyV2+K3BePhydbyaw6bHNz7DAJTZZ8hwUtMXtTZgKs1yrQhBsUqL
         wa3KqbJY2qYN1VPc8w3ayVaceLIZ9JRY/scqEHyPufmLsEaUp/fIjFPhoAkTOXOzzfaM
         TqtaNxXk6GnQgvM2Hp+idbHtSI9VaQgaPeWz6LcXjxUKBFtWABG9UJ8nxoYB7rMYKqIP
         +wuc1rC9TmFAMhdX7DE5of8zJ2jxd/nd8RCXDciuIJPgDLT9T17Ck0VwHYhcBmgU7K3W
         oA1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797387179; x=1797991979;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+uZHkuynjQ2A0LwROqeKeMO/5Lu36C/c6qwF0OSyM9Q=;
        b=bfgUyQKAhPpiLl3BJMaDm/A5kk2puq+0UiAUxVZte8QPkOYo4zoqXHjhULfliuuJRg
         YyebI4ggFKwYKRySW09CYz/sKIn66NEXebKnhBGArL7ynuMUiLFgAdUgY0kIQCXjcqTr
         d2aDHZHNTQZeu9CDUniSjn45K6R09Bukh87/km5ZGKR+ARgMvq+I0mnkDQYQU9xxmDj+
         klM3WF27jF6WwpAzjqjDX/Qr2O1uEv2QjOid9+0D10PeljxQDaIghTXZsItWsamoWl20
         cSUfh8oG85XjHtONgKVJkHVct6cz3O6sqTRs0guUCDv0CqdcrCIJ7aX9cxs6j4uZc0qa
         N+Rg==
X-Forwarded-Encrypted: i=1; AL+hErGLYkdc+BKKCS9xofaioWs+wZmLBpQVhjdQe0PcNwvmiUBKMuWkXusWLMUTe+ic8EXTkr3FWTJOl7qMTg==@vger.kernel.org
X-Gm-Message-State: AB4q+uH0qvApiYn08IF+VH/6+uqqNS7djBfYiN+rKNjxyOo6LfU4aIwF
	1fFThsjJ+USRMOgFXpENv7H22baZUFX7unTe6aPA5evEc8r4mMCnn2I97XgfQwE/Rcc=
X-Gm-Gg: AZFdTZd5oQzXHwd06WRYSy3T/Z+zZ187XYhI9fPMoLARDOZEwj0EsIIStOTiPY3j+0l
	giPF1THPsXf0dXlCACbJvQFJDzKJRfB2gKK/XGyFtOyYwjixONcCkh9dkKE824QE8toqetsRqNm
	Gjf5SN0vagE9EygPtDHWR3leKa+kKJ/3rBLIuhHuLIgBTBomxFo0uSlVb40TpMQvCLTr8SHRkcD
	zQRYtldxYdU3YADcWJD7kFz+BDcqs8xtxHOso60e/IlYwd7eRcsxj9lgOmkZBN46lUfwvuy8vUO
	6sshRFHZ1bF/wOof9GEnDAuu8Qj4Nadel0WI8mKy/WqyZglOUQff025uum0bKGoz4siBCJfzBDx
	IaD0S2A33540zwTIFG+6BPoY7KYAqaUWuzafxj9uWXXVHgXLxOJrsh+ysSzdOo7xfR/LYkzkGjc
	AZvPaCoTluYoyMGJiG4G+fc0Qsmjoh6K6BjsTVQIaFDGX+djjpEcHAowbBUBqLfv1wZtf/sLASk
	UbItddqRF3IL9F3yz+GWIrnLvDRWi0MqOAOxjuB1nIm3sriTHJrNvvCa3JpdcRxh7M2eaTVEcdM
	Yqr3p7mOGPjJAl9Qz2QjN9ZyPGkjgoBv4Qdv+pkP2cI=
X-Received: by 2002:a05:600c:5254:b0:4bc:3a6a:9578 with SMTP id 5b1f17b1804b1-4bd92f62cccmr19826525e9.33.1797387178711;
        Tue, 15 Dec 2026 18:12:58 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7608c03asm3513284b3a.6.2026.12.15.18.12.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 18:12:57 -0800 (PST)
Message-ID: <f96525c6-e3f9-4f88-8728-30a3154262a7@suse.com>
Date: Wed, 16 Dec 2026 12:42:53 +1030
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
Subject: Re: [BUG] Reproducible corruption bug in Btrfs RAID1 direct-read
 repair
To: "Saverio M." <saverio.pub2@gmail.com>, linux-btrfs@vger.kernel.org
References: <e8c6bb47-b218-4f8e-a7c3-ab0df4df5e99@gmail.com>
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
In-Reply-To: <e8c6bb47-b218-4f8e-a7c3-ab0df4df5e99@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/16 11:04, Saverio M. 写道:
> Hi!
> 
> I reproduced a Btrfs RAID1 issue on a Linux 7.3.9 build. Concurrent 
> direct reads sharing a destination page can return EIO. Afterward, reads 
> with separate buffers detect and repair bad copies that were absent 
> before the test.
> 
> The test used two RAM-backed loop devices in a disposable guest. Every 
> block retained at least one good copy. The same QEMU workload passed 
> with buffered I/O.
> 
> The direct-read repair path appears to verify data in the caller’s 
> buffer and then use that buffer for the repair write. A concurrent read 
> can change the buffer before the write.

https://lore.kernel.org/linux-btrfs/cover.1796980162.git.wqu@suse.com/

> 
> The attached standalone test and guest script show the workload. The 
> console log includes the clean control, the overlapping reads and the 
> follow-up verification.
> 
> Regards,
> Saverio M.

