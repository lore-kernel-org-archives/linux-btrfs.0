Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796511888;
	b=a7ZaySnj7ekZ+7lFWwkeiyK8ljlXvVXGqWAoPgvW7eX84ojYQV4eqBFN5naQkYN3sRMx
	 cPwDOAdrKiSI8W5jdOiKjR9iIqEiXxRrLLRA13vttHTScVG6a0uuEVmeqHOOh8A9B3/2u
	 p8+pQKErl6f8wGppVxh2jggnAhPvEgVC0hAdSyxaEtOVPdQJGmSeaTxMIvyIpTFmHfJ27
	 wWBCpLhBiWFkWwY0ONiUV3H5hvIHO8Vfntl52qdMAS9Mcv2/YAUuIehQ3UTJelAXa38V/
	 aEkyI+Wey5YtE6ChAKgT1VVTFZIWP8kvuTLM3uM4MU1paI+eKVrHhqiwkLAPeb9z4kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796511888;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:Received:From:In-Reply-To:
	 References:MIME-Version:Date:X-Gmail-Original-Message-ID:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:X-Attachment-Id;
	bh=68dT6ZhXQynUPfQOlXnz+hzDS5Ng2IwmiLFqEn21mqk=;
	b=kpeB6bMJgysf2DcqHgLTcCLABmOTF+n6RtQ2bJtGJnqnpQYXgQLfYj4W1vUchwIkin9i
	 0CVYRyM9WrxPySKLYcRessIx2UShxXSA2zTBuGvk7gvvJzUWNzeUTB6bGEp7Yi3cILzbe
	 x/lKCedYOx8ljzh4AUwCghQrwjcctx3Mh+Ng6/xlmEKZdE/Rxh/DwLaRho73cWJu+i/UQ
	 xy6FZr7XPemqRzjt2nZOuvgYmfkL8+lnyz5MsecIAEZEu/ZJF6nybQ/uIJlh2tIulxxX6
	 MX3LMoICKzy/eCLz8PeHkjduxZn0YHGQxEEyIWeFclhlsTJj0Tcu5dFnz1FtJI1x5/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b="H/rfyl61";
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B916B606A31F
	for <linux-btrfs@vger.kernel.org>; Sat,  5 Dec 2026 23:04:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B916B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=H/rfyl61
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c51373ae637so120494766b.3
        for <linux-btrfs@vger.kernel.org>; Sat, 05 Dec 2026 15:04:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1796511886; x=1797116686; darn=vger.kernel.org;
        h=content-transfer-encoding:content-disposition:content-type:cc:to
         :subject:message-id:date:mime-version:references:in-reply-to:from
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=68dT6ZhXQynUPfQOlXnz+hzDS5Ng2IwmiLFqEn21mqk=;
        b=H/rfyl61hluF5XEbOf6brjBML/cZOPo+P+AIsrL/YJGNYvc0JBDvAIqf+tS3j42sq3
         C5J3jJmXwKi60JIjVCfq87uvrRClf7MkfmlwwrixIia2zzV4v2M7XrKh3KhzqpgDaM5d
         d/ac0InuGcP2eQGhZHDt9fel5Sh9GgJkNvimc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796511886; x=1797116686;
        h=content-transfer-encoding:content-disposition:content-type:cc:to
         :subject:message-id:date:mime-version:references:in-reply-to:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=68dT6ZhXQynUPfQOlXnz+hzDS5Ng2IwmiLFqEn21mqk=;
        b=j6siSoPDuLiMNJ0iZvUiGRF9p+E0md3zXs3nPlXRE9JJ9yXdBh6Yf94vAgst36UcYr
         cRGYcvR+w1n3p6/reJO4z/KicvD6WJYYnFeEcbSmrJWA61qplKTc8pUI0rWa3iTE0YMw
         zJ3FnLcIzTAjpwJl142eQxn6NMesRnSkWAlCLMtCZAi7+/S5WUx+EhR9Z0a1HN/V18xd
         F2ZYZ/dmTF7/tcLQxk07nBPNj7j+59YdctMPvfo3jzPEpHe1w1dfEoRqoF7Ue/cQVOsW
         WW8HuB0dfc3JdLhs/RTG8vAzbwWDz0t+ZUgwsj1hXJISfU4aJajaGEcZSk9c0WfP/K1d
         t0qQ==
X-Forwarded-Encrypted: i=1; AL+hErH1r+RsV/+qe/4VG3GOHCOkt4Sdd6634HAF4d5DdE+MjDbuAoOuRfc4zuPTuwEgEJwW6w1fPE8tURIk+A==@vger.kernel.org
X-Gm-Message-State: APuU4Z+mwGSAliGV26vA618OVzhQL2BDVN/rUdd5dBh+NeHb2zmDwpnF
	J4eHFhXpYEWNJgDKSdaxyF1akUZxojYC/eaqvzytyLmaiUIgdu5wb3UbD8R0CTz3iRfOXpdvqPB
	lIgbXRK0=
X-Gm-Gg: AZFdTZcZlEuhK+LbyVdpmQm8pfYDpkjLKeX2NdO+rDOoz5Ac7ebBur8B6uUgIT5/3Kc
	2nQlOigXQgOHxLOfNM2gr4X9hBagBU8M2L0jDoFeE/4zhXH0ofQP67Wcd1thAkJbOWcUx6QMxHn
	F+kuxMBdci/8HIDGvMpe7xJ7Lwxo0M3MGYdTx6+nyJneDrBaslm726sg8s0/cSjr+AeHo70+ho6
	z7pVfo7FAijENDqKUBZai/CuH6Rnvzz5WGV+kX1wVZxtXaLenDJXBUuChpKd2ZjmwyqXNyHZG0N
	o99XJEv7s7BYDI/hxA15in5plRDQKxa0BJCXZcODAb1ox+151sayTEHQSD1m51jp5FRaWSaFOLj
	5rEtI061vfUxVj+YLZcJXB5MXWyBlggOf8+8uaWWOJyF9uBLgmIYaWMilNYBb4Lfh91ongYcL/T
	Ewdt1dTLXzUrbnV5HciIkNaWUmH4z/3tDVFQhUp4XOuXOgg5FEfg1K0TJOwZfy2s7Y7TsbCbBzU
	5KTTbLhLOiBdkuEg+Hs73xjJtIAiocOsreSo7zuCRlOMt4J/ko5DZmCHilUnbMET12UyPXP0G/3
	xsETcXkVX9XbwJKJciv0cXhmZYMXdH5ZWrsQFSqMFojtMpzdkUPTVnqa3QyXQ+9Iy7VzSCb1UJA
	NPQ==
X-Received: by 2002:a17:906:2845:b0:c55:410f:73a1 with SMTP id a640c23a62f3a-c55410f7714mr76812266b.14.1796511886070;
        Sat, 05 Dec 2026 15:04:46 -0800 (PST)
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com. [209.85.208.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3b7259sm288207866b.34.2026.12.05.15.04.45
        for <linux-btrfs@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 05 Dec 2026 15:04:45 -0800 (PST)
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b167ffd132so2782978a12.1
        for <linux-btrfs@vger.kernel.org>; Sat, 05 Dec 2026 15:04:45 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErERSlb2flAN3t9oNOhf2btm5RiT2HOhhZ6c9TimPA1UYQQ5ojAzTudDtnIqAH+gSm8om42NLbH70ZWjWQ==@vger.kernel.org
X-Received: by 2002:a05:6402:510e:b0:6bc:91a2:2d24 with SMTP id
 4fb4d7f45d1cf-6bcc1643a4cmr4918718a12.11.1796511885663; Sat, 05 Dec 2026
 15:04:45 -0800 (PST)
Received: from 425495914135 named unknown by gmailapi.google.com with
 HTTPREST; Sat, 5 Dec 2026 15:04:43 -0800
From: Linus Torvalds <torvalds@linux-foundation.org>
In-Reply-To: <741da2ef-2e50-44ac-9df1-901ff7011c7b@suse.com>
References: <CAHk-=wj=0HmkDTTNoa-BrzVs3cTM_S8r=NnabGGRw35Pbrfy-A@mail.gmail.com>
 <68efd4e3-bf51-4f2f-a43c-8db5b7065c11@suse.com> <CAHk-=wgjkTp3HkMxgECWqGFRDWshvUnErW1h_+A95R2ED7Zcww@mail.gmail.com>
 <CAHk-=wjBDw4fSAkFjJhqnF55i0Nim6exWqTbWBcWiddwDhH8Ew@mail.gmail.com> <741da2ef-2e50-44ac-9df1-901ff7011c7b@suse.com>
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 5 Dec 2026 15:04:43 -0800
X-Gmail-Original-Message-ID: <CAHk-=wgEhAYcd=9TUFgi57=xYZQXpU9o53H7oeGqX7ipE1zJTA@mail.gmail.com>
X-Gm-Features: Aa3M54q9mXiHIwRpBaqNLii2ipzaj6wlXAr460M_M1MJbUFUf-yGtPvn8GMheug
Message-ID: <CAHk-=wgEhAYcd=9TUFgi57=xYZQXpU9o53H7oeGqX7ipE1zJTA@mail.gmail.com>
Subject: Re: [PATCH] btrfs: remove pointless prealloc in btrfs_add_inode_to_root
To: Qu Wenruo <wqu@suse.com>
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, 
	linux-btrfs <linux-btrfs@vger.kernel.org>
Content-Type: text/x-patch; charset="UTF-8"
Content-Disposition: attachment
Content-Transfer-Encoding: base64
X-Attachment-Id: dab2c55d177ecee_0

DQoNCk9uIFNhdCwgNSBEZWMgMjAyNiBhdCAxNDo1MiwgUXUgV2VucnVvIDx3cXVAc3VzZS5jb20+
IHdyb3RlOg0KPg0KPiA+IEBAIC0zOTU2LDE4ICszOTU2LDExIEBAIHN0YXRpYyBpbnQgYnRyZnNf
YWRkX2lub2RlX3RvX3Jvb3Qoc3RydWN0DQo+ID4gYnRyZnNfaW5vZGUgKmlub2RlLCBib29sIHBy
ZWFsbG9jKQ0KPg0KPiBVbmZvcnR1bmF0ZWx5LCBzdGlsbCB0aGUgc2FtZSBsaW5lIHdyYXBzLCBh
bmQgc3RpbGwgZmFpbCB0byBhcHBseS4NCg0KV2VsbCwgaXQgZG9lcyBzZWVtIHRvIG5vdyBrZWVw
IGl0IGluIHF1b3RlZC1wcmludGFibGUuIEJ1dCBpdCBhcHBlYXJzDQp0aGF0IEkgd2FzIHdyb25n
OiBldmVuIGluIHF1b3RlZC1wcmludGFibGUsIGl0IHdpbGwgcmVmbG93IHRoZSB0ZXh0Lg0KDQpT
byBpdCB3YXNuJ3QgdGhlIFVTLUFTQ0lJIHBhcnQgLSBpdCB3YXMgcHJvYmFibHkgdGhlICJ0ZXh0
L3BsYWluIiBwYXJ0LiANCg0KSWYgSSBzYXkgInRleHQveC1wYXRjaCIsIG1heWJlIGdtYWlsIHdp
bGwgZmluYWxseSBsZWF2ZSBpdCBhbG9uZS4NCg0KU29tZWJvZHkgaW4gdGhlIGdtYWlsIGRpdmlz
aW9uIGhhcyBhY3R1YWxseSBzcGVudCByZWFsIGVmZm9ydCBvbg0KbWFraW5nIHRoaXMgdGhpbmcg
Y3JhcCBhbmQgY29ycnVwdGluZyBlbWFpbHMuDQoNCiAgICAgICAgICAgICAgICBMaW51cw0KDQot
LQ0KDQpUaGF0IHByZS1hbGxvY2F0aW9uIG9ubHkgZXhpc3RzIGJlY2F1c2UgdGhlIGZ1bmN0aW9u
IHVzZWQgR0ZQX0FUT01JQw0Kd2hlbiBpbnNlcnRpbmcgdGhlIHhhcnJheSBlbnRyeSBpbiB0aGUg
cGFzdCBkdWUgdG8gcnVubmluZyB1bmRlciB0aGUNCmJ0cmZzIGlub2RlX2xvY2sgc3BpbmxvY2su
ICBTZWUgY29tbWl0IDMxMGIyZjVkNWE5NCAoImJ0cmZzOiB1c2UgYW4NCnhhcnJheSB0byB0cmFj
ayBvcGVuIGlub2RlcyBpbiBhIHJvb3QiKSB0aGF0IGludHJvZHVjZWQgdGhlIGNvZGUuDQoNCkJ1
dCB0aGF0IHNwaW5sb2NrIHdhcyB0aGVuIHJlbW92ZWQgaW4gY29tbWl0IGUyODQ0Y2NlNzVjOSAo
ImJ0cmZzOg0KcmVtb3ZlIGlub2RlX2xvY2sgZnJvbSBzdHJ1Y3QgYnRyZnNfcm9vdCBhbmQgdXNl
IHhhcnJheSBsb2NrcyIpIGFuZCB0aGUNCnNlcGFyYXRlIHhhX3Jlc2VydmUoKSBjYWxsIG1ha2Vz
IG5vIHNlbnNlIGFueSBtb3JlLiAgUmVtb3ZlIGl0LCBhbG9uZw0Kd2l0aCB0aGUgbm93IHBvaW50
bGVzcyAncHJlYWxsb2MnIGFyZ3VtZW50Lg0KDQpUaGlzIHdhcyBmb3VuZCBiZWNhdXNlIHRoZSBj
b2RlIGdvdCB0aGUgdGhlIHhhX2xvY2sgc3BpbmxvY2sgdHdpY2UgYXMNCm11Y2ggYXMgaXQgcmVh
bGx5IG5lZWRlZCwgYW5kIGl0IHNob3dlZCB1cCBpbiBwcm9maWxlcy4NCg0KU2lnbmVkLW9mZi1i
eTogTGludXMgVG9ydmFsZHMgPHRvcnZhbGRzQGxpbnV4LWZvdW5kYXRpb24ub3JnPg0KLS0tDQog
ZnMvYnRyZnMvaW5vZGUuYyB8IDE1ICsrKystLS0tLS0tLS0tLQ0KIDEgZmlsZSBjaGFuZ2VkLCA0
IGluc2VydGlvbnMoKyksIDExIGRlbGV0aW9ucygtKQ0KDQpkaWZmIC0tZ2l0IGEvZnMvYnRyZnMv
aW5vZGUuYyBiL2ZzL2J0cmZzL2lub2RlLmMNCmluZGV4IDk1Yzk1MzA1NTRkMC4uNjVlMWM5Y2Q3
ZjJiIDEwMDY0NA0KLS0tIGEvZnMvYnRyZnMvaW5vZGUuYw0KKysrIGIvZnMvYnRyZnMvaW5vZGUu
Yw0KQEAgLTM5NDYsNyArMzk0Niw3IEBAIHN0YXRpYyBpbnQgYnRyZnNfaW5pdF9maWxlX2V4dGVu
dF90cmVlKHN0cnVjdCBidHJmc19pbm9kZSAqaW5vZGUpDQogCXJldHVybiAwOw0KIH0NCiANCi1z
dGF0aWMgaW50IGJ0cmZzX2FkZF9pbm9kZV90b19yb290KHN0cnVjdCBidHJmc19pbm9kZSAqaW5v
ZGUsIGJvb2wgcHJlYWxsb2MpDQorc3RhdGljIGludCBidHJmc19hZGRfaW5vZGVfdG9fcm9vdChz
dHJ1Y3QgYnRyZnNfaW5vZGUgKmlub2RlKQ0KIHsNCiAJc3RydWN0IGJ0cmZzX3Jvb3QgKnJvb3Qg
PSBpbm9kZS0+cm9vdDsNCiAJc3RydWN0IGJ0cmZzX2lub2RlICpleGlzdGluZzsNCkBAIC0zOTU2
LDE4ICszOTU2LDExIEBAIHN0YXRpYyBpbnQgYnRyZnNfYWRkX2lub2RlX3RvX3Jvb3Qoc3RydWN0
IGJ0cmZzX2lub2RlICppbm9kZSwgYm9vbCBwcmVhbGxvYykNCiAJaWYgKGlub2RlX3VuaGFzaGVk
KCZpbm9kZS0+dmZzX2lub2RlKSkNCiAJCXJldHVybiAwOw0KIA0KLQlpZiAocHJlYWxsb2MpIHsN
Ci0JCXJldCA9IHhhX3Jlc2VydmUoJnJvb3QtPmlub2RlcywgaW5vLCBHRlBfTk9GUyk7DQotCQlp
ZiAocmV0KQ0KLQkJCXJldHVybiByZXQ7DQotCX0NCi0NCi0JZXhpc3RpbmcgPSB4YV9zdG9yZSgm
cm9vdC0+aW5vZGVzLCBpbm8sIGlub2RlLCBHRlBfQVRPTUlDKTsNCisJZXhpc3RpbmcgPSB4YV9z
dG9yZSgmcm9vdC0+aW5vZGVzLCBpbm8sIGlub2RlLCBHRlBfTk9GUyk7DQogDQogCWlmICh4YV9p
c19lcnIoZXhpc3RpbmcpKSB7DQogCQlyZXQgPSB4YV9lcnIoZXhpc3RpbmcpOw0KIAkJQVNTRVJU
KHJldCAhPSAtRUlOVkFMKTsNCi0JCUFTU0VSVChyZXQgIT0gLUVOT01FTSk7DQogCQlyZXR1cm4g
cmV0Ow0KIAl9IGVsc2UgaWYgKGV4aXN0aW5nKSB7DQogCQlXQVJOX09OKCEoaW5vZGVfc3RhdGVf
cmVhZF9vbmNlKCZleGlzdGluZy0+dmZzX2lub2RlKSAmIChJX1dJTExfRlJFRSB8IElfRlJFRUlO
RykpKTsNCkBAIC00MTg2LDcgKzQxNzksNyBAQCBzdGF0aWMgaW50IGJ0cmZzX3JlYWRfbG9ja2Vk
X2lub2RlKHN0cnVjdCBidHJmc19pbm9kZSAqaW5vZGUsIHN0cnVjdCBidHJmc19wYXRoDQogDQog
CWJ0cmZzX3N5bmNfaW5vZGVfZmxhZ3NfdG9faV9mbGFncyhpbm9kZSk7DQogDQotCXJldCA9IGJ0
cmZzX2FkZF9pbm9kZV90b19yb290KGlub2RlLCB0cnVlKTsNCisJcmV0ID0gYnRyZnNfYWRkX2lu
b2RlX3RvX3Jvb3QoaW5vZGUpOw0KIAlpZiAocmV0KQ0KIAkJZ290byBvdXQ7DQogDQpAQCAtNjc5
MSw3ICs2Nzg0LDcgQEAgaW50IGJ0cmZzX2NyZWF0ZV9uZXdfaW5vZGUoc3RydWN0IGJ0cmZzX3Ry
YW5zX2hhbmRsZSAqdHJhbnMsDQogCQl9DQogCX0NCiANCi0JcmV0ID0gYnRyZnNfYWRkX2lub2Rl
X3RvX3Jvb3QoQlRSRlNfSShpbm9kZSksIGZhbHNlKTsNCisJcmV0ID0gYnRyZnNfYWRkX2lub2Rl
X3RvX3Jvb3QoQlRSRlNfSShpbm9kZSkpOw0KIAlpZiAoV0FSTl9PTihyZXQpKSB7DQogCQkvKiBT
aG91bGRuJ3QgaGFwcGVuLCB3ZSB1c2VkIHhhX3Jlc2VydmUoKSBiZWZvcmUuICovDQogCQlidHJm
c19hYm9ydF90cmFuc2FjdGlvbih0cmFucywgcmV0KTsNCi0tIA0KMi41Ni4wLjMxMy5nOTc1YTc1
Y2E5MA0KUGVya2VsZSwgZ21haWwsIMOkbMOkIHVza28gZXR0w6QgdMOkbcOkIG9uIFVTLUFTQ0lJ
J3RhDQo=
