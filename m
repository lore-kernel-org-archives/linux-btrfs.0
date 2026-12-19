Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797647990;
	b=r3pWU4ETJiXuIZR6c/gCx4PTQ9Vtcs/uj9n90NYdJeCwAuVd13+DoojSf2Ww1yGIo941
	 LL8ZsL9BzIqBlNAKiMb98F8jfkKkpvsSmg1F7SOfUllMuu5V9IbVt00adOKb0sRtQ4bnQ
	 iEaeg3YEva0ccwyCwgfe+0X/NBbg/g55DBsTjqjUm6r54LjQaK/1sBOpHKJg6PAsCJDOf
	 L7u7fUfkhdSr2UTV+DdUJbMuUI5L7Hyxr0gUzHS0kkCA8ECVXlWwJYdv/M6NKXpDn2DBi
	 JlKJVS1tG7OtyD6P82w+jDPmyK/pa2WiJQxG8J7ii8KCH0jXn56YBO3wfyYB65/w+vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797647990;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=EqrUOZZ/XiYCu9cmcpuqea+O3dWBy1N3zF6aiS8sugU=;
	b=XJ+4N3S3a0NigxIskLSuumP8bjZ7J0FDxiNH6/lee+Yq4SPQPi7Dc0rMGMgUTxipm9mW
	 Ra/rxITJrlXMJbhKpLCcWhiqu5DMMq9EVcepOWvJ6Yk6Meg1TNYeuDwdTxmVsnfACvUgE
	 sI3CKbt4qkI6OGJ+bXRBTd4i5xbfS5gwtHjAEnnpsVvf5zOMQmKdsp53quYY6t6PU0Mhg
	 /Qp3yyITpz5Ja8/d2PmiqliCuInu3edsmvu9Avcr4UsuYL8TR0lGBNs8VP4+78UnLcppB
	 WE7epvudYqMq65j9VmywWtkyIeaMrE3+qbouo3x71jSpLwMo/ZvQ/8EdIT2k9pKQ1aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=CuPDeycB;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5264606A32E
	for <linux-btrfs@vger.kernel.org>; Sat, 19 Dec 2026 02:39:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5264606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=CuPDeycB
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bdb10988eeso688495e9.1
        for <linux-btrfs@vger.kernel.org>; Fri, 18 Dec 2026 18:39:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797647988; x=1798252788; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EqrUOZZ/XiYCu9cmcpuqea+O3dWBy1N3zF6aiS8sugU=;
        b=CuPDeycBEMnKJg3VNSWm0USvvTLofXEFeHUHdlhJ+VRiegWCLjSRlHU6MR17mfeea/
         0+P48Vk4oI3ShMVPQfVadX6aSTlAxAnQ8NBATwQJAz+i0BtfuVY6YPftFQ/6NnRoX5On
         jMuwcqCt+Z9Y78DCiviSL6bWwli5oai9Pir7lzWN5hTJXYOweX5fqJWZGYYcFqaSkwXR
         pxqmO1GWcuO21OJJMRGAyLZN4/nEhEzUSTQ/zRtLml2j77cI/NDZ/ooP0X/TVZLEUFCA
         m2raRugIiGbmqz8moTh6hXqpSHizGaGwUb8X1D5wb6lDsEQ44PLb/8D1KEEJMtb0CGMf
         PBiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797647988; x=1798252788;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EqrUOZZ/XiYCu9cmcpuqea+O3dWBy1N3zF6aiS8sugU=;
        b=eqmaRVI78+VduS+0ZwenlD3V9tQPX/PvQLLn3mMCDEk9JVtEiCyfRtl3rjk+i2oZkH
         Al3+TbwQSmSTjuBeJlFOqZPXQFGsEPY9xE4QAYwnRGcTH+IcI/gKu3KC1lo4bZvakLVr
         nT5A2rqFBp0chw9g/JK0zwTchH07viYUJtMjBFohTia+QpnrWUrDppY/VEbPHlwGTka4
         z36PXj0WOqXd8Wa7ow4RKLH5i3EcasVloRhc77fJs1/QO2VebCpsSGVLDpMq3AkezO5y
         0jZD/szC+QTFeSeJca5sbQNgENVlsB6Na9xLlstwnEh44PvCx/DjGhl+Ip9Cv3e9MXJr
         yqgg==
X-Forwarded-Encrypted: i=1; AL+hErEbtMbs6iascAf3yiMpZqzHe3rW35ZRS8mvSfZwZrf0GBwumHmOVbnliDRFUuTsG8uGMYHC3qYupIztcg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFN8m/2F7IkNTBqv8GCopvpv+ttG7InfOjeBtpJ5llgq8pmbFbU
	wG4EHFhsdUoV7+uOKvx+JNnAqCEfDm+5O0xsIy6cyRPHpKOi51ArO6zSjxisCGr7YBs=
X-Gm-Gg: AZFdTZde7o86IGS/aSg02P3++f9aRXf6BINIF/QzyKAqcXwAh4mHKW8XU87tywKohjs
	trs7IilCilS+XkvC3cTjQ7LF/fG0ODulxdyWkmCwxQOU8mYOFxdBRbHa1ovmT7zSe3G/jFb8BXm
	THXOljP+mul6tv9us01tKHUXcOAXPTmgR1yMuPMwfOyPRKdKiv9kJCLxNxPGxDJG2hRQBeQJunC
	QIZlhOkdtJ2i/+Fyc0gVYO57rK/le9Wi+YQgpousuU3HEOZyNQ0q56rXhUV9uygUrzqqDJZRE/i
	DaU3pLYZ74zXflQcekWs+yO2f2hJjZI5UXEjGWYrrModP7hXfqdJre0prBRzekGjrVWtKjgGV9C
	ZEyslx/Nhmj2hP6puta47F4KkPtutoHW2ysGtzLggY//qBgYcngEPl18TjhO5OL7JpnW6ncXMcW
	ejSckOFfmK4AC/nY2u/WrTArv5b1j4/FvAlsVedvjybE0XEpk360vgxk9jRcgAeHS64xvZp4lFv
	pYYDrJjKp8ERvUirrGLMMsHpKARUfeBlF45AczcLUt3XJoGmUkfFcQGvgCMJbwrM27BIqCVPi76
	re+jDaia0ApQlXESpEcZ9z4d2BLG66YMgXWfMnI8/iTpYfly31NXFxm8388tE7oS
X-Received: by 2002:a05:600c:8a18:b0:4bd:828c:2304 with SMTP id 5b1f17b1804b1-4bdb27346aamr1319975e9.1.1797647988043;
        Fri, 18 Dec 2026 18:39:48 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm1473160c88.9.2026.12.18.18.39.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 18:39:46 -0800 (PST)
Message-ID: <b3ab9b8a-8042-44d3-9841-4ed29de0e4ab@suse.com>
Date: Sat, 19 Dec 2026 13:09:40 +1030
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
Subject: Re: [PATCH] btrfs: don't drop noacl on a remount without acl or noacl
To: Yifan Feng <evanfengff@gmail.com>
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>,
 Josef Bacik <josef@toxicpanda.com>,
 Johannes Thumshirn <johannes.thumshirn@wdc.com>,
 Christian Brauner <brauner@kernel.org>, linux-btrfs@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261202002243.72027-1-evanfengff@gmail.com>
 <0694a7cc-cf2e-41f1-bd5e-4dbbda284178@suse.com>
 <20261219005836.91495-1-evanfengff@gmail.com>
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
In-Reply-To: <20261219005836.91495-1-evanfengff@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/19 11:28, Yifan Feng 写道:
> On Wed, 2 Dec 2026 14:01:44 +1030 Qu Wenruo <wqu@suse.com> wrote:
> 
>> Will push to for-next soon.
> 
> Hi Qu,
> 
> I do not see this patch in for-next yet (25ded2c60db9).  Is there
> anything I should change or resend?

My bad, now pushed to for-next.

> 
> Thanks,
> Yifan

