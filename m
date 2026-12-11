Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796976710;
	b=Lp0qNw2lnCzgMWZbGfK66CbqTJXBegdZIAm+IHdYcRWIcz7m2xNJ7jzp13Q4pCJjnY9M
	 HukacLL18dgY2lVWhpBGgR/TybA+oRgdlx+FeN8pOtz5+dHe67HTmuJyjrraecv6HjxUK
	 CCrt6m/2rDwbwKEuBQsDcx1nLEm+11hQ+jIDLeLA/TD8G04EORN29iW5QWXRzMGUgt8O6
	 6jAWBgXlwjy4Lr57jkoBSDiuOhhmYmxjM/ZBhvhxVvSqiiA226uTvC9dNjDlOiQxugYCj
	 BEUCyPBRRUFBBDuSfoQ4+z4HYb4470dZnxScux3bfO78mPesJDIOU4J+U2k0i9Upd/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796976710;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:Autocrypt:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Ct6ajNJ3CkYmxaiSHv9DqgEfV5a+bayAYDiqNcfjWQE=;
	b=MnWkXUz/GRPJCtmca32AUn8RfzU2sYrYqHOE+4WrftmamAcNHx5qTxcN57opvvnc84xu
	 nAnWKLcqFV00+qAx2XYut2TBPA8kILWSflzyDfu+MnCAqS4sa1haRwbE3n0Emq7e+eJ5K
	 EgTfilAI2O0tGCnPl7LSi2kFyged7pewZ6/mUp9ma370jVBLqov+Jzq+5HBVrQ3hiPjAC
	 MK7Q3cIVCkq+iJky9yyiR0HeIzAx4Ie4dFMxechHsV4wlhNYLWZveogPcCrteyo5sptZ2
	 FyjcB5m4kKQWVW6KQZYZ5c5tii2dwaE9/mlRaR9fANi65fgSui6i+0xs84ZG6WaJuJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=NjEBTsq0;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43B62606A325
	for <linux-btrfs@vger.kernel.org>; Fri, 11 Dec 2026 08:11:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43B62606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=NjEBTsq0
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c55d67e5a29so56652266b.3
        for <linux-btrfs@vger.kernel.org>; Fri, 11 Dec 2026 00:11:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796976708; x=1797581508; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ct6ajNJ3CkYmxaiSHv9DqgEfV5a+bayAYDiqNcfjWQE=;
        b=NjEBTsq0hYoVU6z6pxIYbymBZreZM6BQoqszb0fqSsHzpuNDt8GS7YAmYTEo2m7OeC
         0Agitbq9PfchjoCPOv5LBleqC2Fq7JuxpPK4sfQJDZYwwpovJNnrfEFZpG/JLTTtNomn
         LmkrPpha4u1A4sAaZlXD+7aYRnYpDV6X4VgVPwF52kE4v0gOKpWHv7VIOvSVaLUmOpwA
         Vr/EoxD9W9izV2kiZwpsMrFJaj9Apb67Krg0/7DpWGsrBcFo/yvCSc66rJ3aRK6K+YdR
         ZmMekxaZQBPxnDCIXwZQlMHg/48Hm2YdeeaJElBEa7UnTj0JPyof0ethI1m+en00yPzF
         +cDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796976708; x=1797581508;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ct6ajNJ3CkYmxaiSHv9DqgEfV5a+bayAYDiqNcfjWQE=;
        b=faRIN3rf1ycmStwo+PN2Gb+aPXjhkGGm0LP4Dj1jSph8WWL/XPO84xKQnluDEYt5CI
         pUtFdvcOx9NHysVYpCz+vnIiBY59pX7d7852hCE9ze4B/ksDsP0m4GHGQW40kDLlmjLD
         mB/roMx6D9tl6f129BC7V84bUpKYnAUy2bNSG72//78zi0GRWD9mjxuMS04aIaabAsS3
         997HmKCUlI07ToqFMYzFHyyvaOykPQVMISkipZZXQAcL7Lw1G1jEJUrl1aRXe3TbGCrx
         pdBjIxsxF2V80Ongz0n58fFOmjO0FCvN/8TA/gZUmia6Vhhzx1wJS3ZyXYlg+NfNQuQ9
         EKcg==
X-Gm-Message-State: AB4q+uFE7200tYMBgUFHV5H0pASL7/gpS0ewgqLkKFQEhnef0n9DJhh5
	he4FNpOpxEpi2s77l4H8uqpdEfkB5+V8V5PVdOFlZa3UgyroLOaj4qsYUJYeCUt959KpMYtM6/z
	b2qv5yr8=
X-Gm-Gg: AZFdTZcDJ9jnH+FH3nLNC9ia2BWId4PFB3IFXHEVSduUK0IhmdoRuqeJy8ONuS/Uh4y
	rAJDqEt15dZDzeAMozhrnwFlqlByLHIGuUbpTHGvcwl0w6g99zl8JP+2v4KHehCT23u9WoEW1zq
	LQ0ITQJCs2k23Bxo7TJpHMs2p8pkWZv+bfIsOqMQ5WbHI1i+4YNmszKgOejaLL1F6mgdh1ljCGG
	7DNG252AKPM9zN5ovVKrOlH+mhIC/jvZ23msLIz63i4kM1p9AxV5C5VGCTM/ZfyEWJGy2gn4ptG
	3vljHWXd6OuY707L+iiWTltMxwxJMleRV+KGqxsOtMyoqj1+xojIK2Z2m0+Mv8a+CBylmgQhLEL
	0Kuzk0H9rChFJY7wixThFj9ZgmKfZRKiF7BYpjzAxciDJTUvoa0fWWX9JJmZuznnmS7cF3xUqxI
	sLvxIPt+xWxy691mVRW8T+gzO31EWv9w21meK4KmzDl/QWpBLqPpOKPxQ9A6Gzk2PdDxkfAc89F
	mSJBfTwkqzMIrjWnrg88N6SGaW5x7gXGzAsNRXdEGG14QABbHiK5F8ohRcUbaE6IdSILn4T6tgA
	Yi/2gDj+r59QtbomnObLIQ==
X-Received: by 2002:a17:907:844:b0:c55:8918:ef26 with SMTP id a640c23a62f3a-c55d119f60cmr105457366b.36.1796976708467;
        Fri, 11 Dec 2026 00:11:48 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f25501d9sm1153191b3a.40.2026.12.11.00.11.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 00:11:47 -0800 (PST)
Message-ID: <a7acf7e3-88c0-4a22-88c0-408b7e7ff877@suse.com>
Date: Fri, 11 Dec 2026 18:41:42 +1030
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
Subject: Re: [PATCH v3 2/2] btrfs: always bounce direct reads for inodes with
 data checksum
To: Christoph Hellwig <hch@infradead.org>
Cc: linux-btrfs@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 linux-xfs@vger.kernel.org
References: <cover.1796772463.git.wqu@suse.com>
 <ac77b66a63b26aa60f72ae19f6be463bc5a8c7fb.1796772463.git.wqu@suse.com>
 <axuvXblif-Fyx5-p@infradead.org>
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
In-Reply-To: <axuvXblif-Fyx5-p@infradead.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/11 18:37, Christoph Hellwig 写道:
> On Wed, Dec 09, 2026 at 10:01:53AM +1030, Qu Wenruo wrote:
>> - Always bounce direct reads for inodes with data csum
>>    Unlike the XFS lazy bounce, we can not afford a false alert to
>>    persistently increase the error counter.
> 
> So don't increment those counters or print the messages if you know
> this is an unbounce read?

That includes the buffered read.

I don't want to make the simple data checksum to be unnecessarily 
complex, especially the performance penalty is acceptable to me.

Thanks,
Qu
